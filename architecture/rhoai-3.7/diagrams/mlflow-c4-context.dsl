workspace "MLflow (RHOAI 3.7)" "C4 model generated from architecture/rhoai-3.7/mlflow.md" {
    model {
        dataScientist = person "Data Scientist" "Tracks experiments, registers models and prompts, inspects GenAI traces"

        mlflow = softwareSystem "MLflow" "Shared multi-tenant tracking server, model/prompt/skills registries, GenAI tracing and artifact proxy. Workspaces = Kubernetes namespaces" {
            server = container "MLflow Tracking Server" "uvicorn (4 workers) on 5000/TCP. Hosts the FastAPI and Flask apps" "Python, uvicorn"
            fastapi = container "FastAPI App" "Native routers: OTLP /v1/traces, jobs, artifacts, skills, MCP servers, server-info. Mounts Flask at /" "Python ASGI"
            flask = container "Flask App" "REST /api/2.0 and /api/3.0, /ajax-api, GraphQL, /health, /version, static UI" "Python WSGI"
            authPlugin = container "kubernetes-auth Plugin" "Per-request SelfSubjectAccessReview on mlflow.kubeflow.org pseudo-resources (mlflow-kubernetes-plugins 2.1.1, external package)" "Python plugin"
            wsProvider = container "kubernetes:// Workspace Provider" "Maps namespaces to read-only workspaces (external package)" "Python plugin"
            ui = container "MLflow UI" "Standalone React UI and module-federation bundle under /mlflow" "React, TypeScript"
            sdk = container "mlflow-skinny / mlflow-tracing" "Client SDKs used by notebooks, pipelines and model servers" "Python SDK"
        }

        mlflowOperator = softwareSystem "MLflow Operator" "Reconciles MLflow and MLflowConfig CRs into the shared deployment, Service and HTTPRoute" "Internal RHOAI"
        rhodsOperator = softwareSystem "rhods-operator" "Enables the MLflow Operator via DataScienceCluster" "Internal RHOAI"
        gateway = softwareSystem "Data Science Gateway" "Gateway API ingress, TLS edge at /mlflow" "Internal RHOAI"
        dashboard = softwareSystem "RHOAI Dashboard" "Embeds the MLflow UI through module federation" "Internal RHOAI"
        workloads = softwareSystem "Notebooks / Pipelines / Model servers" "Log runs, register models, emit traces" "Internal RHOAI"

        k8sApi = softwareSystem "Kubernetes API Server" "SelfSubjectAccessReview and namespace list/watch" "External"
        database = softwareSystem "Backend Store DB" "PostgreSQL / MySQL / MSSQL / SQLite for tracking, registry and trace metadata" "External"
        objectStore = softwareSystem "S3 / S3-compatible Storage" "Artifact storage under workspaces/{ws}/" "External"
        llmProviders = softwareSystem "LLM Providers" "OpenAI, Anthropic, Bedrock, ... (AI Gateway / judges / assistant, disabled by default)" "External Disabled"
        prometheus = softwareSystem "Prometheus" "Optional /metrics scrape" "External"

        # People
        dataScientist -> gateway "Uses MLflow UI and APIs" "HTTPS/443, bearer token"
        dataScientist -> dashboard "Opens embedded MLflow UI"

        # Platform
        rhodsOperator -> mlflowOperator "Enables via DataScienceCluster"
        mlflowOperator -> mlflow "Deploys and configures shared server" "Kubernetes API"
        gateway -> server "Routes /mlflow traffic" "HTTP/5000, forwarded bearer"
        dashboard -> ui "Loads federated UI bundle" "HTTPS/443"
        workloads -> sdk "Uses"
        sdk -> gateway "REST, OTLP/HTTP traces, artifact upload" "HTTPS/443"

        # Internals
        server -> authPlugin "Authorizes each request"
        server -> fastapi "Dispatches requests"
        fastapi -> flask "Forwards unmatched routes" "WSGI bridge"
        flask -> ui "Serves static assets"
        fastapi -> wsProvider "Resolves X-MLFLOW-WORKSPACE"
        flask -> wsProvider "Resolves X-MLFLOW-WORKSPACE"

        # Egress
        authPlugin -> k8sApi "SelfSubjectAccessReview with caller token" "HTTPS/443"
        wsProvider -> k8sApi "List/watch namespaces with pod SA token" "HTTPS/443"
        flask -> database "Reads/writes workspace-filtered metadata" "SQL/5432"
        fastapi -> database "Stores traces and registry data" "SQL/5432"
        fastapi -> objectStore "Proxies artifacts" "HTTPS/443, AWS keys/IAM"
        fastapi -> llmProviders "Gateway / judges / assistant (disabled by default)" "HTTPS/443"
        prometheus -> server "Scrapes /metrics (optional)" "HTTP/5000"
    }

    views {
        systemContext mlflow "SystemContext" {
            include *
            autoLayout
        }

        container mlflow "Containers" {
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
                background #1168bd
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
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
            element "Disabled" {
                opacity 50
            }
        }
    }
}
