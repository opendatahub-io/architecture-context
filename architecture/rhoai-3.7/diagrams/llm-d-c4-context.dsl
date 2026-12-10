workspace "llm-d (RHOAI 3.7)" "Reference topology and configuration source for RHOAI's llm-d serving path" {
    model {
        client = person "Inference Client" "Calls OpenAI-compatible / Anthropic Messages APIs"
        operator = person "Platform Engineer" "Deploys well-lit path guides with kustomize and helm"

        llmd = softwareSystem "llm-d" "Composition repository: guides, Kustomize/Helm recipes and auxiliary images for distributed LLM inference" {
            guides = container "Well-lit path guides" "~30 reference deployments with per-accelerator/engine/provider overlays" "Kustomize + Helm values"
            routerRecipes = container "Router recipes" "Helm values for llm-d-router-standalone / -gateway charts" "Helm values"
            gatewayRecipes = container "Gateway recipes" "Gateway llm-d-inference-gateway per provider" "Kustomize"
            modelRecipes = container "Model server recipes" "decode Deployment / LeaderWorkerSet base and Components" "Kustomize"
            autoscalingRecipes = container "Autoscaling recipes" "KEDA ScaledObjects and OCP Thanos auth bundle" "Kustomize"
            observabilityRecipes = container "Observability recipes" "PrometheusRules, dashboards, OTel/Jaeger" "Kustomize + scripts"
            auxImages = container "Auxiliary images" "llm-d-xpu, llm-d-xpu-sglang, llm-d-rdma-tools (not in RHOAI deploy path)" "Container images"
            helpers = container "Helpers" "Interactive debug pod, Squid multimedia cache" "Kubernetes manifests"

            guides -> routerRecipes "Composes"
            guides -> gatewayRecipes "Composes"
            guides -> modelRecipes "Composes"
            guides -> autoscalingRecipes "Composes"
            guides -> observabilityRecipes "Composes"
        }

        router = softwareSystem "llm-d-router" "EPP, coordinator, disagg routing sidecar" "Internal llm-d"
        kvCache = softwareSystem "llm-d-kv-cache" "Precise prefix-cache routing / KV indexing" "Internal llm-d"
        asyncBatch = softwareSystem "llm-d-async / batch-gateway" "Async and batch processing" "Internal llm-d"
        wva = softwareSystem "llm-d-workload-variant-autoscaler" "WVA autoscaling" "Internal llm-d"

        kserve = softwareSystem "KServe LLMInferenceService" "RHOAI production path; renders equivalent llm-d resources" "Internal RHOAI"
        rhaiis = softwareSystem "RHAIIS vLLM images" "Downstream model server images" "Internal RHOAI"

        vllm = softwareSystem "vLLM / SGLang / TRT-LLM" "Model servers" "External"
        gateway = softwareSystem "Gateway provider" "Istio (only on OpenShift), agentgateway, Envoy AI GW, NGF, GKE" "External"
        gaie = softwareSystem "Gateway API + Inference Extension" "Gateway, HTTPRoute, InferencePool CRDs" "External"
        lws = softwareSystem "LeaderWorkerSet / DisaggregatedSet" "Multi-host and P/D workload controllers" "External"
        keda = softwareSystem "KEDA" "Event-driven autoscaling" "External"
        thanos = softwareSystem "OpenShift Thanos Querier" "Cluster monitoring query API" "OpenShift"
        prometheus = softwareSystem "Prometheus Operator" "PodMonitor / PrometheusRule" "External"
        otel = softwareSystem "OTel Collector / Jaeger" "Distributed tracing" "External"
        hf = softwareSystem "Hugging Face Hub" "Model weights" "External"

        client -> gateway "Inference requests" "HTTP/80 (no TLS, no auth by default)"
        operator -> llmd "Applies guides" "kubectl kustomize / helm"
        gateway -> router "Endpoint selection" "gRPC ext-proc/9002, TLS optional"
        gateway -> vllm "Forwards to selected pod" "HTTP/8000"
        routerRecipes -> router "Installs EPP chart" "Helm OCI"
        gatewayRecipes -> gateway "Creates Gateway" "Gateway API"
        gatewayRecipes -> gaie "Uses CRDs"
        modelRecipes -> vllm "Deploys model servers" "Deployment / LWS / DisaggregatedSet"
        modelRecipes -> lws "Uses CRDs"
        autoscalingRecipes -> keda "Creates ScaledObjects"
        keda -> thanos "Queries EPP metrics" "HTTPS/9091, Bearer SA token"
        observabilityRecipes -> prometheus "Creates PodMonitors / PrometheusRules"
        observabilityRecipes -> otel "Configures tracing" "gRPC OTLP/4317"
        vllm -> hf "Downloads weights" "HTTPS/443, Bearer HF_TOKEN"
        llmd -> kvCache "Configures"
        llmd -> asyncBatch "Configures"
        llmd -> wva "Configures"
        kserve -> llmd "Follows reference topology"
        rhaiis -> vllm "Substitutes images"
    }

    views {
        systemContext llmd "SystemContext" {
            include *
            autoLayout
        }

        container llmd "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape person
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
            element "Internal llm-d" {
                background #7ed321
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "OpenShift" {
                background #f5a623
            }
        }
    }
}
