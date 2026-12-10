workspace {
    model {
        client = person "Inference Client" "Calls OpenAI-compatible completion APIs through the platform gateway"

        sidecar = softwareSystem "llm-d-routing-sidecar" "Deprecated per-pod reverse proxy that orchestrates disaggregated prefill/decode for vLLM" {
            proxy = container "Proxy Server" "http.ServeMux on 8000/TCP: /health, P/D completions, passthrough; TLS termination" "Go"
            connectors = container "P/D Connectors" "nixlv2 (default), nixl and lmcache (deprecated) prefill/decode protocols" "Go"
            allowlist = container "AllowlistValidator" "Optional SSRF guard watching one InferencePool and its Pods" "Go, client-go dynamic informer"
            tlsgen = container "Self-signed TLS Generator" "RSA-4096 10-year cert when no cert-path is mounted" "Go crypto"
        }

        gateway = softwareSystem "Gateway API / Istio Gateway" "Client ingress with Kuadrant AuthPolicy; KServe-managed" "Internal ODH"
        epp = softwareSystem "llm-d EPP (llm-d-router)" "Inference scheduler; selects prefill pod and sets x-prefiller-host-port" "Internal ODH"
        kserve = softwareSystem "KServe LLMInferenceService" "Injects llm-d-routing-sidecar container into decode pods" "Internal ODH"
        successor = softwareSystem "llm-d-router pd-sidecar" "Successor codebase; source of shipped RHOAI 3.7 image" "Internal ODH"
        decoder = softwareSystem "vLLM Decoder" "Local decode server in the same pod (localhost:8001)" "External"
        prefill = softwareSystem "vLLM Prefill Pods" "Remote prefill servers with NIXL KV connector" "External"
        k8s = softwareSystem "Kubernetes API Server" "Serves InferencePool and Pod list/watch" "External"

        client -> gateway "Sends completion requests" "HTTPS"
        gateway -> epp "Routes via InferencePool"
        epp -> sidecar "Forwards request with x-prefiller-host-port" "HTTPS/8000"
        kserve -> sidecar "Injects into decode pod template"
        successor -> sidecar "Supersedes"

        proxy -> connectors "Dispatches /v1/chat/completions and /v1/completions"
        proxy -> tlsgen "Generates cert when no cert-path"
        connectors -> allowlist "Validates prefill host"
        connectors -> prefill "Prefill leg: max_tokens=1, do_remote_decode=true" "HTTP (HTTPS opt-in)"
        connectors -> decoder "Decode leg with kv_transfer_params" "HTTP/8001 localhost"
        proxy -> decoder "Passthrough of other paths" "HTTP/8001 localhost"
        allowlist -> k8s "List/watch inferencepools and pods" "HTTPS/6443, SA token"
        decoder -> prefill "Pulls KV cache" "NIXL/UCX"
    }

    views {
        systemContext sidecar "SystemContext" {
            include *
            autoLayout
        }

        container sidecar "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
