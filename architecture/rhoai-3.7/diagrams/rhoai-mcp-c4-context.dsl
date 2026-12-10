workspace {
    model {
        agentUser = person "AI Agent User" "Uses Claude Code, Claude Desktop or GitHub Copilot to manage RHOAI resources"
        admin = person "Platform Admin" "Deploys RHOAI and configures rhoai-mcp overlays"

        rhoaiMcp = softwareSystem "rhoai-mcp" "MCP server exposing RHOAI resources as agent-callable tools, resources and prompts" {
            server = container "rhoai-mcp server" "MCP SDK v2 MCPServer on Starlette, served by uvicorn on 8000/TCP (/mcp, /sse, /health)" "Python"
            authMw = container "OIDCAuthMiddleware" "Bearer-token authentication via TokenReview or JWKS JWT (OIDC overlays only)" "Python ASGI middleware"
            rbacMw = container "RBACMiddleware" "Per-user tools/list filtering and tools/call denial via SubjectAccessReview" "Python MCP middleware"
            plugins = container "PluginManager + Plugins" "Domain plugins (projects, connections, storage, inference, automl, model_registry) and composites (cluster, meta, planner)" "Python / pluggy"
            planner = container "Embedded llm-d Planner" "GPU sizing and model recommendation" "Python library"
            k8sClient = container "K8sClient" "SA, user-token or impersonation Kubernetes client with managed-by delete guard" "kubernetes Python client"
        }

        k8sApi = softwareSystem "Kubernetes / OpenShift API" "Cluster API server: CRUD, TokenReview, SubjectAccessReview" "External"
        router = softwareSystem "OpenShift Router" "Edge-TLS Route rhoai-mcp, 443 to 8000" "External"
        oidcIdp = softwareSystem "OIDC Issuer" "External IdP discovery and JWKS (JWT mode only)" "External"

        kserve = softwareSystem "KServe" "InferenceServices, ServingRuntimes and v2 inference endpoints" "Internal ODH"
        modelRegistry = softwareSystem "Model Registry / Model Catalog" "Registered models, catalog and benchmarks" "Internal ODH"
        kubeflow = softwareSystem "Kubeflow Notebooks / DSP / Trainer v2" "Workbench, pipeline server and training resources (opt-in plugins)" "Internal ODH"
        rhoaiOperator = softwareSystem "RHOAI Operator" "Deploys overlays/rhoai with params.env image substitution" "Internal ODH"
        mcpLifecycle = softwareSystem "MCP Lifecycle Operator" "Alternative deployment via MCPServer CR" "Internal ODH"
        mcpGateway = softwareSystem "MCP Gateway" "Aggregated MCP access; requires stateless HTTP mode" "Internal ODH"
        remotePlanner = softwareSystem "llm-d Planner backend" "Optional remote Planner REST service" "Internal ODH"

        agentUser -> router "Sends MCP requests" "HTTPS/443, Bearer token in OIDC mode"
        router -> rhoaiMcp "Forwards to /mcp" "HTTP/8000 plaintext"
        mcpGateway -> rhoaiMcp "Proxies MCP tool calls" "HTTP/8000"
        admin -> rhoaiOperator "Enables component"
        rhoaiOperator -> rhoaiMcp "Deploys and configures" "Kustomize"
        mcpLifecycle -> rhoaiMcp "Deploys from MCPServer CR" "Kubernetes API"

        rhoaiMcp -> k8sApi "Resource CRUD, TokenReview, SAR" "HTTPS/443, SA or caller token"
        rhoaiMcp -> kserve "Manages ISVCs and calls /v2/models/{name}/infer" "HTTPS/443 + HTTP/HTTPS per URL"
        rhoaiMcp -> modelRegistry "Queries registry and syncs catalog benchmarks" "HTTP/8080 or HTTPS/8443"
        rhoaiMcp -> kubeflow "Manages Notebooks, DSPAs, TrainJobs via K8s API" "HTTPS/443"
        rhoaiMcp -> oidcIdp "Fetches discovery and JWKS" "HTTPS/443"
        rhoaiMcp -> remotePlanner "Requests GPU plans (remote mode)" "HTTP/8000"

        server -> authMw "Authenticates requests (OIDC mode)"
        server -> rbacMw "Filters and authorizes tools"
        rbacMw -> plugins "Dispatches tool calls"
        plugins -> planner "Uses for recommendations"
        plugins -> k8sClient "Calls Kubernetes"
        authMw -> k8sApi "TokenReview" "HTTPS/443"
        rbacMw -> k8sApi "SubjectAccessReview" "HTTPS/443"
        k8sClient -> k8sApi "Resource operations" "HTTPS/443"
        planner -> modelRegistry "Benchmark sync" "HTTPS/8443"
        plugins -> kserve "AutoML predict" "HTTP/HTTPS"
    }

    views {
        systemContext rhoaiMcp "SystemContext" {
            include *
            autoLayout
        }

        container rhoaiMcp "Containers" {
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
