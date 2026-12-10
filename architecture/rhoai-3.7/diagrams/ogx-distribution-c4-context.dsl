workspace {
    model {
        user = person "AI Engineer / Application" "Calls the OpenAI-compatible /v1 API, Anthropic Messages API and RAG tooling"

        ogx = softwareSystem "OGX Distribution (odh-ogx-core-rhel9)" "RHOAI container image for the OGX server (formerly Llama Stack) with pre-configured providers" {
            entrypoint = container "entrypoint.sh" "Reads *_FILE secrets, picks run config, optionally wraps with OpenTelemetry, execs ogx run --insecure" "Shell"
            server = container "OGX Server" "Serves /v1 and /v1alpha APIs on 8321/TCP (HTTP); routes to env-gated providers; optional OAuth2 JWT + owner ABAC" "Python FastAPI/uvicorn, ogx 1.4.1+rhaiv.0"
            config = container "config.yaml" "Generated runtime config: providers, Postgres storage backends, auth/ABAC" "YAML"
            cache = container "Model/data cache" "Docling models, HF embedding model, tiktoken encodings from the modelcar stage" "Filesystem"
            files = container "localfs file store" "Uploaded file content in the container filesystem (ephemeral unless PVC/S3)" "Filesystem"
        }

        operator = softwareSystem "OGX Operator" "Deploys the image per OGX CR, sets env/secrets, owns Service" "Internal RHOAI"
        praxis = softwareSystem "Praxis Proxy" "Identity propagation and tenant isolation in front of OGX" "Internal RHOAI"
        kserve = softwareSystem "KServe / vLLM / MaaS" "Primary inference and embedding backend" "Internal RHOAI"
        docling = softwareSystem "Docling Serve" "Optional remote document conversion" "Internal RHOAI"
        prometheus = softwareSystem "User Workload Prometheus" "Scrapes /metrics via ServiceMonitor" "Internal RHOAI"
        konflux = softwareSystem "Konflux" "Hermetic multi-arch image build (konflux-central pipelines)" "Internal RHOAI"

        postgres = softwareSystem "PostgreSQL" "Required KV and SQL backend for all stores" "External"
        saas = softwareSystem "SaaS Inference Providers" "OpenAI, Azure OpenAI, AWS Bedrock, Vertex AI/Gemini, watsonx, Anthropic" "External"
        vectordb = softwareSystem "Vector Databases" "Remote Milvus, pgvector, Qdrant" "External"
        s3 = softwareSystem "S3" "Optional file storage" "External"
        search = softwareSystem "Web Search" "Brave / Tavily" "External"
        mcp = softwareSystem "MCP Servers" "Remote tools, per request" "External"
        oidc = softwareSystem "OIDC Issuer" "JWKS for JWT validation when AUTH_ISSUER set" "External"
        otlp = softwareSystem "OTLP Collector" "Traces/metrics when OTEL_SERVICE_NAME set" "External"
        aipcc = softwareSystem "AIPCC / RHEL AI Index" "Base image cpu-torch2.13-el9.8 and hash-locked Python wheels" "External"

        user -> praxis "Calls OGX through (optional)" "HTTP"
        user -> server "Calls /v1 chat, responses, files, vector stores" "HTTP/8321 via platform ingress"
        praxis -> server "Forwards with propagated identity" "HTTP/8321"
        operator -> entrypoint "Deploys and configures pod"
        entrypoint -> server "exec ogx run --insecure"
        server -> config "Loads"
        server -> cache "Uses for file processing"
        server -> files "Stores file content"
        prometheus -> server "Scrapes /metrics" "HTTP, 60s"

        server -> postgres "Reads/writes state and metadata" "PostgreSQL/5432"
        server -> kserve "Inference and embeddings" "HTTP/HTTPS, Bearer"
        server -> docling "Remote document conversion (optional)" "HTTP/HTTPS"
        server -> saas "Inference (env-gated)" "HTTPS/443, API key / IAM"
        server -> vectordb "Vector store operations (env-gated)" "gRPC/HTTP/PostgreSQL"
        server -> s3 "File storage (env-gated)" "HTTPS/443"
        server -> search "Web search tool" "HTTPS/443"
        server -> mcp "Tool calls" "HTTP/SSE"
        server -> oidc "Fetches JWKS" "HTTPS/443"
        server -> otlp "Exports telemetry" "gRPC 4317 / HTTP 4318"

        konflux -> ogx "Builds image (x86_64, arm64, ppc64le, s390x)"
        konflux -> aipcc "Prefetches base image and wheels"
    }

    views {
        systemContext ogx "SystemContext" {
            include *
            autoLayout
        }

        container ogx "Containers" {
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
                shape Person
            }
        }
    }
}
