workspace {
    model {
        client = person "Inference Client" "Sends OpenAI-compatible inference requests through the Gateway"
        operator = person "Platform Engineer" "Installs IPP per Gateway via Helm and writes PayloadProcessorConfig"

        ipp = softwareSystem "llm-d Inference Payload Processor" "Pluggable Envoy ext-proc service that inspects and mutates LLM request/response payloads for payload-aware routing" {
            runner = container "payload-processor" "controller-runtime manager; loads PayloadProcessorConfig and registers plugins" "Go binary"
            extproc = container "ext-proc server" "envoy.service.ext_proc.v3.ExternalProcessor; runs plugin pipelines and returns header/body mutations" "gRPC 9004/TCP"
            health = container "Health server" "grpc.health.v1.Health for readiness and GKE health checks" "gRPC 9005/TCP"
            metrics = container "Metrics / pprof server" "ipp_* Prometheus metrics and /debug/pprof" "HTTP 9090/TCP"
            reconciler = container "ConfigMap reconciler" "Watches ipp-managed=true ConfigMaps for adapter to base-model mappings" "controller-runtime reconciler"
            plugins = container "Plugin framework + ModelSelector" "Request/response plugins; Filter, Score, Pick model selection" "Go library"
            datastore = container "Datalayer + in-memory store" "Request metadata, cost metadata, models.json pricing and groups" "In-process"

            runner -> extproc "Starts"
            runner -> health "Starts"
            runner -> metrics "Starts"
            runner -> reconciler "Registers when base-model-to-header is configured"
            extproc -> plugins "Runs pipeline"
            plugins -> datastore "Reads adapters, scores, pricing"
            reconciler -> datastore "Updates adapter map"
        }

        gateway = softwareSystem "Inference Gateway" "Envoy-based Istio Gateway or GKE gateway (Gateway API)" "Internal Platform"
        epp = softwareSystem "llm-d-router EPP" "Endpoint Picker; selects pod inside an InferencePool; provides shared plugin interfaces" "Internal Platform"
        modelServers = softwareSystem "Model Servers" "vLLM pods and LoRA adapters behind InferencePools" "Internal Platform"
        k8s = softwareSystem "Kubernetes API" "ConfigMaps, TokenReview, SubjectAccessReview" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scraping" "External"
        otlp = softwareSystem "OpenTelemetry Collector" "Trace collection" "External"

        client -> gateway "Sends inference requests" "HTTPS/443"
        gateway -> extproc "Streams request/response headers, body, trailers" "gRPC ext_proc 9004/TCP, TLS self-signed (unverified), no auth"
        gateway -> epp "Asks for endpoint in selected InferencePool"
        gateway -> modelServers "Forwards request routed by X-Gateway-Model-Name / X-Gateway-Base-Model-Name" "HTTP/8000"
        modelServers -> k8s "Publish adapter mappings in ipp-managed ConfigMaps"
        reconciler -> k8s "Watches ConfigMaps (read-only)" "HTTPS/6443, SA token"
        metrics -> k8s "TokenReview / SubjectAccessReview" "HTTPS/6443"
        prometheus -> metrics "Scrapes /metrics" "HTTP/9090, Bearer token"
        runner -> otlp "Exports traces (optional)" "gRPC/4317, plaintext"
        operator -> ipp "Installs Helm chart, configures plugins"
    }

    views {
        systemContext ipp "SystemContext" {
            include *
            autoLayout
        }

        container ipp "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal Platform" {
                background #7ed321
            }
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape person
            }
        }
    }
}
