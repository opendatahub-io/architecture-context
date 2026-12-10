workspace {
    model {
        user = person "Namespace Admin / Editor" "Declares MCPServer resources via kubectl or GitOps"
        mcpClient = person "Agentic / LLM Client" "Consumes MCP tools through a gateway"

        mcplo = softwareSystem "MCP Lifecycle Operator" "Deploys, verifies, network-isolates and publishes Model Context Protocol servers" {
            controller = container "MCPServer Controller" "Renders Deployment/Service/NetworkPolicy or resolves BYO refs, runs MCP initialize handshake, manages conditions" "Go controller-runtime"
            webhook = container "Webhook Server" "Validating admission policy and MCPServer version conversion on 9443" "Go HTTPS"
            httprouteProvider = container "httproute Provider" "Reconciles MCPGatewayBinding into Gateway API HTTPRoute" "Go controller (conditional)"
            kuadrantProvider = container "kuadrant Provider" "Reconciles MCPGatewayBinding into HTTPRoute plus MCPServerRegistration" "Go controller (conditional)"
            crdWatcher = container "CRD Watcher" "Lazily starts gateway providers when their CRDs appear" "Go controller"
            logLevel = container "Log-level Controller" "Adjusts log level from ConfigMap at runtime" "Go controller"
            operands = container "Managed MCP Servers" "Per-MCPServer Deployment, ClusterIP Service and NetworkPolicy in tenant namespace" "Operand"
        }

        k8s = softwareSystem "Kubernetes API Server" "Cluster API, admission and conversion" "External"
        certManager = softwareSystem "cert-manager" "Issues self-signed webhook and metrics certificates" "External"
        gatewayApi = softwareSystem "Gateway API Gateway" "Shared ingress for HTTPRoutes" "Internal ODH"
        kuadrant = softwareSystem "Kuadrant MCP Gateway" "Aggregated MCP tool routing via MCPGatewayExtension" "Internal ODH"
        monitoring = softwareSystem "OpenShift Monitoring" "Prometheus scraping via ServiceMonitor" "Internal ODH"
        platformOperator = softwareSystem "RHOAI Platform Operator" "Deploys the operator via DataScienceCluster and kustomize" "Internal ODH"

        user -> k8s "Creates MCPServer" "HTTPS/6443"
        k8s -> webhook "Admission and conversion requests" "HTTPS/443->9443"
        controller -> k8s "Watches and manages resources" "HTTPS/6443"
        controller -> operands "MCP initialize handshake" "HTTP(S)/spec.config.port"
        crdWatcher -> httprouteProvider "Starts when CRDs exist"
        crdWatcher -> kuadrantProvider "Starts when CRDs exist"
        httprouteProvider -> gatewayApi "Creates HTTPRoute attached to Gateway" "HTTPS/6443"
        kuadrantProvider -> kuadrant "Creates MCPServerRegistration" "HTTPS/6443"
        kuadrantProvider -> gatewayApi "Creates HTTPRoute" "HTTPS/6443"
        mcpClient -> gatewayApi "Calls MCP tools" "HTTP/HTTPS"
        gatewayApi -> operands "Routes to MCP server Service" "HTTP/HTTPS"
        kuadrant -> operands "Routes tool calls" "HTTP/HTTPS"
        certManager -> webhook "Provides serving certificate"
        monitoring -> mcplo "Scrapes /metrics" "HTTPS/8443"
        platformOperator -> mcplo "Deploys"
    }

    views {
        systemContext mcplo "SystemContext" {
            include *
            autoLayout
        }

        container mcplo "Containers" {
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
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
        }
    }
}
