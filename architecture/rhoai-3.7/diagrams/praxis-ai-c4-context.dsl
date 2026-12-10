workspace {
    model {
        client = person "AI Application / Developer" "Calls LLM, MCP and A2A APIs through SDKs, Codex, Claude Code or apps"
        operator = person "Platform Operator" "Authors the YAML config and deploys the gateway"

        praxisAi = softwareSystem "Praxis AI" "AI-aware gateway on Praxis/Pingora: classifies, translates, routes and applies policy to LLM, MCP and A2A traffic" {
            server = container "praxis-ai-proxy" "CLI, config load/validate/dump, crypto provider install, FIPS enforcement, hot reload; listener 8080/TCP, admin 9901/TCP" "Rust binary"
            filters = container "praxis-ai-filters" "Routing, inference, guardrails, token usage, rate limit, quota, metering, cloud auth, agentic, OpenTelemetry, identity guard" "Rust library"
            apis = container "praxis-ai-apis" "Provider translators, MCP client/core, state_owner, SubRequestClient/AddressPolicy, OpenSSL hash seam" "Rust library"
            extProc = container "praxis-ai-llmd-ext-proc" "Envoy ext_proc gRPC client for llm-d EPP (optional feature)" "Rust library"
            store = container "praxis-ai-store (+lifecycle, backends)" "StateOwner-scoped Responses/Conversations store; PostgreSQL and SQLite pools (experimental)" "Rust library"
        }

        praxisCore = softwareSystem "Praxis core" "Proxy runtime, filter framework, listeners, TLS, admin API (git main)" "External"
        hosted = softwareSystem "Hosted LLM Providers" "OpenAI, Anthropic, Azure OpenAI, AWS Bedrock, Vertex AI" "External"
        idp = softwareSystem "Cloud Identity" "Entra ID, Google OAuth2, GCP metadata" "External"
        postgres = softwareSystem "PostgreSQL" "Responses/Conversations store" "External"
        valkey = softwareSystem "Valkey / Redis" "Token rate-limit counters, policy sessions" "External"
        s3 = softwareSystem "S3-compatible Storage" "Files byte store" "External"
        lakera = softwareSystem "Lakera Guard" "Hosted guardrails" "External"
        prometheus = softwareSystem "Prometheus / OpenTelemetry" "Metrics and tracing" "External"

        vllm = softwareSystem "vLLM" "Primary inference backend" "Internal ODH"
        llmisvc = softwareSystem "KServe LLMInferenceService" "Model serving; model ID rewrite target" "Internal ODH"
        llmd = softwareSystem "llm-d EPP" "Inference scheduler / endpoint picker" "Internal ODH"
        ogx = softwareSystem "OGX (Llama Stack)" "Files API and vector-store search" "Internal ODH"
        kuadrant = softwareSystem "Kuadrant / Authorino MCP Gateway" "Per-user MCP tool authorization" "Internal ODH"
        nemo = softwareSystem "NeMo Guardrails (TrustyAI)" "Request/response/reasoning screening" "Internal ODH"

        client -> server "Chat Completions, Responses, Messages, MCP, A2A" "HTTP/1.1, HTTP/2 8080/TCP, optional TLS"
        operator -> server "Provides YAML config" "-c / PRAXIS_CONFIG"
        server -> filters "Runs filter chains"
        filters -> apis "Uses translators and callout client"
        filters -> extProc "Endpoint picking (optional)"
        filters -> store "Persists stateful APIs"
        server -> praxisCore "Delegates runtime"

        filters -> vllm "Proxies inference" "HTTP/HTTPS"
        filters -> llmisvc "Routes publisher-qualified model IDs" "HTTP/HTTPS"
        extProc -> llmd "Endpoint selection" "gRPC ext_proc"
        apis -> ogx "File / vector search" "HTTP"
        apis -> kuadrant "MCP tool calls, forwarded authorization" "HTTP (MCP)"
        apis -> nemo "Content safety" "HTTP/HTTPS"
        apis -> lakera "Content safety" "HTTPS"
        filters -> hosted "Hosted inference (API key / SigV4 / Entra / ADC)" "HTTPS/443"
        apis -> idp "Token fetch" "HTTPS/443, HTTP/80 metadata"
        store -> postgres "State store (client cert or SCRAM)" "PostgreSQL+TLS/5432"
        filters -> valkey "Rate-limit counters" "RESP/6379"
        apis -> s3 "Files bytes (SigV4)" "HTTPS/443"
        prometheus -> server "Scrapes /metrics" "HTTP/9901"
    }

    views {
        systemContext praxisAi "SystemContext" {
            include *
            autoLayout
        }

        container praxisAi "Containers" {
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
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
