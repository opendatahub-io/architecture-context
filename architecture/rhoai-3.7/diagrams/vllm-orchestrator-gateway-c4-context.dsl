workspace "vllm-orchestrator-gateway" "RHOAI 3.7 - TrustyAI guardrails gateway" {
    model {
        client = person "API Client" "Application or OpenAI-compatible SDK calling guarded chat completions"
        admin = person "Platform Administrator" "Defines detector pipelines and routes in the gateway config"

        gateway = softwareSystem "vllm-orchestrator-gateway" "Fixed-policy OpenAI-compatible gateway that injects route detectors and applies fallback messages" {
            server = container "Axum HTTP Server" "Serves POST /{route}/v1/chat/completions on 0.0.0.0:8090 (plain HTTP), JSON or SSE" "Rust, Axum 0.7, Tokio"
            handler = container "Route Handler" "Dispatches streaming vs non-streaming, injects detectors, rewrites output on detections" "Rust"
            orchClient = container "Orchestrator Client" "Shared HTTP(S) client with optional service-CA trust and mTLS identity" "reqwest + native-tls (OpenSSL)"
            configLoader = container "Config Loader" "Parses and validates YAML config at startup (panics on invalid)" "Rust, serde_yml"
        }

        edge = softwareSystem "Edge Proxy / Route" "TLS termination and authentication in front of the gateway (not defined in repo)" "External"
        orchestrator = softwareSystem "FMS Guardrails Orchestrator" "Runs detectors and generation via /api/v2/chat/completions-detection" "Internal RHOAI"
        detectors = softwareSystem "Detector Services" "e.g. guardrails-regex-detector; called by the orchestrator" "Internal RHOAI"
        vllm = softwareSystem "vLLM Model Server" "OpenAI-compatible generation backend behind the orchestrator" "Internal RHOAI"
        operator = softwareSystem "TrustyAI Service Operator" "Deploys the gateway image and mounts config and TLS (inferred)" "Internal RHOAI"
        serviceCa = softwareSystem "OpenShift service-ca" "Provides serving certificates and CA bundle (inferred)" "External"

        client -> edge "Chat completion requests" "HTTPS"
        edge -> server "Forwards requests" "HTTP/8090"
        server -> handler "Dispatches"
        configLoader -> handler "Routes, detectors, fallback messages"
        handler -> orchClient "Detector-enriched payload"
        orchClient -> orchestrator "POST /api/v2/chat/completions-detection" "HTTP or HTTPS+mTLS / 8032 default"
        orchestrator -> detectors "Runs input/output detection" "HTTP/gRPC"
        orchestrator -> vllm "Generates completions" "HTTP/gRPC"
        operator -> gateway "Deploys, mounts config + TLS files"
        serviceCa -> gateway "Client cert and CA bundle (mounted files)"
        admin -> configLoader "Authors GATEWAY_CONFIG YAML"
    }

    views {
        systemContext gateway "SystemContext" {
            include *
            autoLayout
        }

        container gateway "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape person
            }
        }
    }
}
