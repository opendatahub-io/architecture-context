workspace "llm-d-deployer" "C4 model for the deprecated llm-d Helm chart (v1.0.23) in RHOAI 3.7" {
    model {
        user = person "Platform Engineer" "Installs the llm-d chart and creates ModelService CRs"
        client = person "Inference Client" "Sends OpenAI-compatible inference requests"

        llmd = softwareSystem "llm-d-deployer (llm-d Helm chart)" "Deprecated monolithic Helm chart installing the llm-d distributed LLM inference stack" {
            installer = container "Quickstart installer" "Installs Gateway API/GIE CRDs, gateway provider, HF secret, optional monitoring, then helm install" "Bash"
            controller = container "ModelService controller" "Reconciles ModelService CRs into vLLM, EPP, InferencePool, InferenceModel and HTTPRoute resources" "Go, ghcr.io/llm-d/llm-d-model-service:v0.0.15"
            presets = container "Preset ConfigMaps" "Templated YAML fragments for decode/prefill/EPP/pool resources" "ConfigMap"
            gateway = container "Inference Gateway" "Gateway API Gateway, HTTP :80, Istio inference ext-proc" "Envoy (Istio / kgateway / GKE L7)"
            epp = container "Endpoint Picker (EPP)" "Envoy ext-proc choosing target vLLM pod via prefix/load/KV-cache/session scorers" "Go, llm-d-inference-scheduler:v0.1.0"
            decode = container "Decode pods" "routing-proxy :8000 forwarding to vLLM :8001; NIXL :5557" "Go sidecar + Python vLLM"
            prefill = container "Prefill pods" "vLLM computing prompt KV cache, transferred via NIXL" "Python vLLM, llm-d:0.0.8"
            redis = container "Redis" "KV-cache index and LMCache lookup, :8100, auth off" "Bitnami Redis subchart"
        }

        k8s = softwareSystem "Kubernetes API" "Cluster control plane" "External"
        gie = softwareSystem "Gateway API + Inference Extension" "Gateway, HTTPRoute, InferencePool, InferenceModel CRDs" "External"
        istio = softwareSystem "Istio / kgateway / GKE L7" "Gateway implementation" "External"
        hf = softwareSystem "Hugging Face Hub" "Model weights and tokenizers" "External"
        prom = softwareSystem "Prometheus Operator" "Metrics via ServiceMonitor" "External"
        thanos = softwareSystem "OpenShift Monitoring (Thanos Querier)" "Metrics query API for Grafana quickstart" "Internal Platform"
        grafana = softwareSystem "Grafana Operator (quickstart)" "llm-d and inference-gateway dashboards" "External"
        modelServiceRepo = softwareSystem "llm-d upstream images" "llm-d-model-service, inference-scheduler, routing-sidecar, vLLM, inference-sim" "Internal Platform"
        kserve = softwareSystem "KServe LLMInferenceService" "Supported RHOAI llm-d delivery path (successor)" "Internal Platform"

        user -> installer "Runs quickstart"
        user -> k8s "Creates ModelService CR" "HTTPS/443"
        installer -> k8s "Installs CRDs and helm release" "HTTPS/443"
        client -> gateway "Inference requests" "HTTP/80, no auth"
        gateway -> epp "ext-proc endpoint selection" "gRPC/9002 TLS (skip verify)"
        gateway -> decode "Routes to InferencePool target" "HTTP/8000"
        epp -> redis "KV-cache index lookup" "RESP/8100"
        decode -> prefill "P/D prefill hop" "HTTP/8000"
        prefill -> decode "KV-cache transfer" "NIXL/UCX 5557"
        decode -> redis "LMCache lookup" "RESP/8100"
        controller -> k8s "Watches ModelServices, creates child resources" "HTTPS/443 SA token"
        controller -> presets "Reads baseConfigMapRef"
        epp -> k8s "Watches pods, endpointslices, pools" "HTTPS/443"
        decode -> hf "Downloads model" "HTTPS/443 HF_TOKEN"
        prefill -> hf "Downloads model" "HTTPS/443 HF_TOKEN"
        epp -> hf "Downloads tokenizer" "HTTPS/443 HF_TOKEN"
        gateway -> istio "Implemented by"
        llmd -> gie "Consumes CRDs"
        prom -> decode "Scrapes /metrics" "HTTP/8000"
        prom -> epp "Scrapes /metrics" "HTTP/9090 bearer"
        grafana -> thanos "Queries metrics" "HTTPS/9091 skip verify"
        llmd -> modelServiceRepo "Deploys external images"
        kserve -> llmd "Supersedes (lineage)"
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
                background #6aa9ea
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
