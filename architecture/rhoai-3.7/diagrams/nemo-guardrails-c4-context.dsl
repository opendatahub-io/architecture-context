workspace {
    model {
        user = person "Application Developer" "Builds LLM applications that call the guarded endpoint"

        orchestrator = softwareSystem "TrustyAI Guardrails Tooling" "Orchestrated guardrail checks (inferred consumer)" "Internal RHOAI"
        operator = softwareSystem "TrustyAI Service Operator" "Deploys the guardrails server and mounts rails config (inferred)" "Internal RHOAI"

        nemo = softwareSystem "NeMo Guardrails" "Programmable guardrails for LLM conversations: OpenAI-compatible guarded proxy and check service" {
            entrypoint = container "Container Entrypoint" "Validates CONFIG_ID/PORT and launches the server, optionally with OTel instrumentation" "bash"
            server = container "Guardrails Server" "OpenAI-compatible /v1/chat/completions, /v1/checks, config listing, health. 8000/TCP HTTP, no app-level auth" "Python FastAPI / uvicorn"
            legacyChecks = container "Legacy Checks Router" "Deprecated /v1/guardrail/checks (Sunset 2027-02-01)" "Python FastAPI router"
            library = container "Guardrails Library" "Input/output/retrieval/tool rails: regex, Presidio/spaCy, YARA, hf_classifier, content safety, self-check" "Python"
            metrics = container "Metrics Exporter" "Opt-in Prometheus endpoint, 9464/TCP" "OpenTelemetry / prometheus-client"
            models = container "Bundled Models" "Offline modelcar models: MiniLM, Snowflake Arctic Embed, spaCy, NLTK punkt, Wolf Defender, Granite Guardian HAP" "Hugging Face cache"
        }

        kserve = softwareSystem "KServe / vLLM" "Main and task LLM serving (OpenAI-compatible)" "Internal RHOAI"
        aipcc = softwareSystem "AIPCC Base Images and Index" "cpu-torch2.13-el9.8 base image and RHEL AI PyPI index" "Internal RHOAI"
        openai = softwareSystem "OpenAI / Azure OpenAI" "Hosted LLM and embeddings providers" "External"
        classifiers = softwareSystem "Remote HF Classifiers" "Remote classifier / content-safety endpoints" "External"
        vendors = softwareSystem "Open-source Third-party Rails" "F5, Zscaler AI Guard, Polygraf, Guardrails AI, GCP NL API" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scraping" "External"
        otlp = softwareSystem "OTLP Collector" "Trace collection" "External"

        user -> server "Sends chat completions" "HTTP/8000 (TLS at edge if fronted)"
        orchestrator -> server "Calls check and chat endpoints" "HTTP/8000"
        orchestrator -> legacyChecks "Calls deprecated detailed checks" "HTTP/8000"
        operator -> nemo "Deploys Deployment/Service, mounts /app/config"
        entrypoint -> server "Launches with --disable-chat-ui"
        server -> legacyChecks "Mounts router"
        server -> library "Runs rails per config"
        library -> models "Loads offline"
        server -> metrics "Exports metrics (opt-in)"
        server -> kserve "Generates completions" "HTTP/HTTPS, API key or forwarded Bearer"
        library -> kserve "LLM-based rails" "HTTP/HTTPS"
        server -> openai "Generation and embeddings" "HTTPS/443, API key"
        library -> classifiers "Classifier rails" "HTTPS, optional mTLS"
        library -> vendors "Vendor rails if enabled" "HTTPS/443, vendor API key"
        server -> otlp "Exports traces (opt-in)" "gRPC/HTTP"
        prometheus -> metrics "Scrapes /metrics" "HTTP/9464"
        nemo -> aipcc "Built on base image and index"
    }

    views {
        systemContext nemo "SystemContext" {
            include *
            autoLayout
        }

        container nemo "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
