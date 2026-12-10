workspace "llm-d-router" "C4 context for llm-d-router (source: architecture/rhoai-3.7/llm-d-router.md)" {
    model {
        client = person "Inference Client" "Sends OpenAI-compatible inference requests"
        platformAdmin = person "Platform Admin" "Deploys LLMInferenceService / Helm charts and tunes scheduling"

        router = softwareSystem "llm-d-router" "Intelligent entry point for LLM inference traffic: Envoy ext_proc Endpoint Picker plus P/D sidecar and Coordinator" {
            epp = container "Endpoint Picker (EPP)" "Envoy ext_proc server; runs plugin pipeline (filters, scorers, pickers, flow control) to choose a model-server endpoint. 9002 ext_proc, 9003 health, 9090 metrics, 5557 ZMQ" "Go, gRPC, controller-runtime"
            controllers = container "Embedded watchers" "Read-only InferencePool, Pod, InferenceObjective and InferenceModelRewrite reconcilers populating an in-memory datastore" "Go, controller-runtime"
            sidecar = container "pd-sidecar" "Disaggregated Encode/Prefill/Decode orchestration in front of the local decode model server. 8000/TCP HTTPS" "Go reverse proxy"
            coordinator = container "Coordinator" "OpenAI-compatible E/P/D pipeline orchestrator; optional Redis-backed async broker. 8080/TCP HTTPS" "Go HTTP service"
        }

        gateway = softwareSystem "Gateway (Envoy / Istio / AgentGateway)" "Shared L7 gateway; HTTPRoute targets InferencePool and calls EPP via ext_proc" "Internal Platform"
        kserve = softwareSystem "KServe LLMInferenceService" "Provisions EPP, InferencePool and HTTPRoute in RHOAI" "Internal Platform"
        gie = softwareSystem "Gateway API Inference Extension" "InferencePool API (inference.networking.k8s.io/v1)" "Internal Platform"
        modelServers = softwareSystem "vLLM / SGLang model servers" "Decode, prefill and encode workers; publish metrics and KV-cache events" "Internal Platform"
        render = softwareSystem "vLLM render service" "Tokenization / prompt rendering" "Internal Platform"
        llmdAsync = softwareSystem "llm-d-async" "Async request API used by the Coordinator" "Internal Platform"
        k8s = softwareSystem "Kubernetes API" "Watches, Leases, TokenReview/SubjectAccessReview" "External"
        redis = softwareSystem "Redis 7.4+" "Cross-replica load sync, kvblock index, async broker (optional)" "External"
        latencyPredictor = softwareSystem "Latency predictor" "Python training/prediction servers (optional)" "External"
        otel = softwareSystem "OpenTelemetry Collector" "Trace collection" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scraping via ServiceMonitor" "External"
        media = softwareSystem "External media URLs" "Multimodal media downloaded by the Coordinator" "External"

        # Relationships
        client -> gateway "Inference requests" "HTTPS/443"
        client -> coordinator "E/P/D pipeline requests" "HTTPS/8080 TLS 1.2+, no auth"
        platformAdmin -> kserve "Creates LLMInferenceService"
        kserve -> router "Deploys EPP, InferencePool, HTTPRoute"

        gateway -> epp "ext_proc callout per request" "gRPC/9002 TLS 1.2+, optional mTLS"
        gateway -> sidecar "Forwards to selected decode pod" "HTTPS/8000"
        gateway -> modelServers "Forwards to selected endpoint" "HTTP/HTTPS 8000"

        controllers -> k8s "Watches InferencePool, Pods, InferenceObjective, InferenceModelRewrite; Leases" "HTTPS/6443 SA token"
        controllers -> gie "Consumes InferencePool"
        epp -> modelServers "Scrapes /metrics" "HTTP/HTTPS, InsecureSkipVerify default"
        modelServers -> epp "KV-cache events" "ZMQ/5557 plaintext"
        epp -> render "Tokenization" "HTTP/HTTPS 8000, optional mTLS"
        epp -> latencyPredictor "Predicted latency" "HTTP 8000/8001+"
        epp -> redis "Cross-replica sync / kvblock index" "RESP"
        epp -> otel "Traces" "OTLP/gRPC 4317"
        prometheus -> epp "Scrapes metrics" "HTTP(S)/9090 TokenReview+SAR"

        sidecar -> modelServers "Prefill/encode on remote workers, decode on local server" "HTTP/HTTPS, header-supplied host:port"
        sidecar -> k8s "SSRF allowlist watch (optional)" "HTTPS/6443"

        coordinator -> gateway "Encode/prefill/decode calls" "HTTP/80, HMAC x-llm-d-trusted-caller-auth"
        coordinator -> render "Prompt rendering" "HTTP/8080"
        coordinator -> redis "Async broker" "RESP"
        coordinator -> llmdAsync "Uses async request API"
        coordinator -> media "Downloads media" "HTTPS/443"
    }

    views {
        systemContext router "SystemContext" {
            include *
            autoLayout
        }

        container router "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal Platform" {
                background #7ed321
                color #000000
            }
        }
    }
}
