workspace {
    model {
        user = person "Platform Engineer" "Describes LLM workload requirements and reviews model/GPU recommendations"
        apiClient = person "External API Client" "Calls the backend REST API directly through the planner-backend Route"

        planner = softwareSystem "llm-d Planner" "Turns business requirements into SLO-driven model/GPU recommendations and deployable KServe or llm-d manifests" {
            ui = container "UI" "Streamlit web UI: planner flow, Capacity Planner, GPU Recommender, DB admin" "Python Streamlit, 8501/TCP"
            backend = container "Backend API" "Intent extraction, specification, recommendation ranking, capacity planning, YAML generation, cluster deploy" "Python FastAPI/uvicorn, 8000/TCP"
            db = container "Benchmark DB" "Benchmark summaries on PVC planner-data-pvc" "SQLite WAL" "Database"
            ollama = container "Ollama" "Default in-namespace LLM server running granite3.3:2b" "ollama/ollama, 11434/TCP"
            cli = container "planner CLI / PyPI library" "Command-line and programmatic access to the planner core" "Python"
        }

        modelCatalog = softwareSystem "RHOAI Model Catalog" "Validated model performance benchmarks" "Internal RHOAI"
        kserve = softwareSystem "KServe" "Serves generated InferenceServices" "Internal RHOAI"
        llmd = softwareSystem "llm-d" "Alternative deployment stack for generated bundles" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus UWM" "Scrapes generated ServiceMonitors" "Internal RHOAI"
        serviceCA = softwareSystem "OpenShift Service CA" "Injects CA bundle for Model Catalog TLS" "Internal RHOAI"
        router = softwareSystem "OpenShift Router" "Edge-terminated Routes for UI and backend" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "Node listing and kubectl operations" "External"
        vertex = softwareSystem "Vertex AI (Claude)" "Alternative LLM provider" "External"
        openai = softwareSystem "OpenAI-compatible API" "Alternative LLM provider" "External"
        hf = softwareSystem "HuggingFace Hub" "Model configs and LMArena dataset" "External"
        aa = softwareSystem "Artificial Analysis API" "Model quality scores" "External"

        user -> router "Uses UI" "HTTPS/443, no auth"
        apiClient -> router "Calls API" "HTTPS/443, no auth"
        router -> ui "Forwards" "HTTP/8501"
        router -> backend "Forwards" "HTTP/8000"
        ui -> backend "Calls REST API" "HTTP/8000"
        backend -> db "Reads/writes benchmarks" "file I/O"
        backend -> ollama "Intent extraction" "HTTP/11434"
        cli -> backend "Shares planner core library" "in-process"
        backend -> modelCatalog "Syncs benchmarks" "HTTPS/8443, Bearer SA token"
        backend -> k8s "Lists nodes; kubectl apply/get/delete" "HTTPS/443, SA token"
        backend -> kserve "Generates InferenceService manifests"
        backend -> llmd "Generates kustomize/values bundles"
        backend -> prometheus "Generates ServiceMonitor manifests"
        serviceCA -> backend "Provides CA bundle via ConfigMap planner-service-ca"
        backend -> vertex "Intent extraction" "HTTPS/443, GCP ADC"
        backend -> openai "Intent extraction" "HTTPS/443, Bearer"
        backend -> hf "Fetches model configs, LMArena" "HTTPS/443, optional HF_TOKEN"
        backend -> aa "Fetches quality scores" "HTTPS/443, optional AA_API_KEY"
    }

    views {
        systemContext planner "SystemContext" {
            include *
            autoLayout
        }

        container planner "Containers" {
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
            element "Database" {
                shape Cylinder
            }
        }
    }
}
