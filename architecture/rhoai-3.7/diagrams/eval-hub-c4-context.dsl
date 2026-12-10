workspace "eval-hub (RHOAI 3.7)" "C4 model generated from architecture/rhoai-3.7/eval-hub.md" {
    model {
        dataScientist = person "Data Scientist" "Submits LLM evaluation jobs and manages benchmark collections"
        aiAgent = person "AI Agent" "Uses EvalHub through Model Context Protocol tools"

        evalHub = softwareSystem "EvalHub" "Multi-tenant REST service that catalogs evaluation providers and benchmark collections and runs LLM evaluation jobs as Kubernetes Jobs" {
            api = container "eval-hub API" "REST API /api/v1/evaluations/*, SQL persistence, runtime orchestration, MLflow/OCI export, resource janitor. 8080/TCP bound to 127.0.0.1" "Go HTTP service"
            metrics = container "Metrics Server" "Prometheus /metrics on 0.0.0.0:8081, unauthenticated" "Go HTTP listener"
            mcp = container "evalhub-mcp" "Exposes EvalHub as MCP tools, resources and prompts over stdio or Streamable HTTP (3001/TCP)" "Go MCP server"
            sidecar = container "eval-runtime-sidecar" "In-pod reverse proxy in each job pod. Injects SA, MLflow, OCI and model credentials" "Go reverse proxy"
            init = container "eval-runtime-init" "Stages test data from Git, Hugging Face and S3 into the job pod" "Go init container"
            genWorker = container "eval-generation-worker" "LLM agent loop that generates benchmark collections in a Kubernetes Job. Not built by Dockerfile.konflux" "Go batch worker"
            catalog = container "Provider and Collection Catalog" "17 provider definitions and 18 benchmark collections loaded at startup" "YAML config"
            database = container "SQL Database" "Jobs, providers, collections with tenant_id isolation" "PostgreSQL / SQLite" "Database"
        }

        trustyOperator = softwareSystem "TrustyAI Service Operator" "Deploys EvalHub from the EvalHub CR, provisions RBAC, injects sidecar image and provider ConfigMaps" "Internal RHOAI"
        kubeRbacProxy = softwareSystem "kube-rbac-proxy" "Authenticates and authorizes callers, sets X-User / X-Tenant headers" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "RHOAI web UI" "Internal RHOAI"
        mlflow = softwareSystem "MLflow" "Experiment tracking and results export" "Internal RHOAI"
        hardwareProfiles = softwareSystem "HardwareProfile CRs" "infrastructure.opendatahub.io/v1 job resource settings" "Internal RHOAI"
        kueue = softwareSystem "Kueue" "LocalQueues for job scheduling" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "Jobs, ConfigMaps, Secrets, NetworkPolicies, pod logs, Events" "External"
        adapters = softwareSystem "Provider Adapter Images" "lm-evaluation-harness, garak, ragas, guidellm, lighteval, inspect, MTEB, NeMo Guardrails, deepeval" "External"
        modelEndpoints = softwareSystem "Model Inference Endpoints" "KServe or external LLM endpoints under evaluation" "External"
        ociRegistry = softwareSystem "OCI Registry" "Stores evaluation cards and bundles" "External"
        dataSources = softwareSystem "Git / Hugging Face / S3" "Test data and source repositories" "External"
        otlp = softwareSystem "OpenTelemetry Collector" "Traces, metrics, logs" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scraping" "External"

        dataScientist -> dashboard "Uses"
        dataScientist -> kubeRbacProxy "Calls EvalHub REST API" "HTTPS/8443, Bearer token"
        dashboard -> kubeRbacProxy "Calls EvalHub REST API" "HTTPS/8443, Bearer token"
        aiAgent -> mcp "Invokes MCP tools" "stdio or HTTP/3001"
        mcp -> kubeRbacProxy "Calls REST API" "HTTPS/8443"
        kubeRbacProxy -> api "Forwards with X-User / X-Tenant" "HTTP/8080 loopback or TLS 1.2+"
        trustyOperator -> evalHub "Deploys and configures"
        catalog -> api "Loaded at startup"

        api -> database "Reads/writes, filtered by tenant_id" "SQL/5432"
        api -> k8s "Creates Jobs, ConfigMaps, Secrets, NetworkPolicies in tenant namespace" "HTTPS/6443, SA token"
        api -> hardwareProfiles "Reads" "HTTPS/6443"
        api -> kueue "Lists LocalQueues" "HTTPS/6443"
        api -> mlflow "Sets up experiments, exports results" "HTTPS, Bearer SA token"
        api -> ociRegistry "Pushes evaluation cards/bundles" "HTTPS/443"
        api -> otlp "Exports telemetry" "gRPC/4317"
        prometheus -> metrics "Scrapes" "HTTP/8081, no auth"

        k8s -> adapters "Runs adapter container in job pod"
        adapters -> sidecar "Sends all platform/model traffic" "HTTP/8080 localhost"
        init -> dataSources "Downloads test data" "HTTPS/443"
        sidecar -> kubeRbacProxy "Posts job status events" "HTTPS/8443, projected SA token"
        sidecar -> mlflow "Tracking" "HTTPS, injected Bearer"
        sidecar -> ociRegistry "Pushes artifacts" "HTTPS/443, registry token"
        sidecar -> modelEndpoints "Inference" "HTTPS, injected API key"
        genWorker -> modelEndpoints "LLM tool-calling loop" "HTTPS, model credential"
    }

    views {
        systemContext evalHub "SystemContext" {
            include *
            autoLayout
        }

        container evalHub "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape Person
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
            element "Database" {
                shape Cylinder
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
        }
    }
}
