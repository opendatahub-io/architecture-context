workspace "mcp-lifecycle-module-operator" "RHOAI 3.7 module operator for the MCP Lifecycle Operator" {
    model {
        user = person "Platform User" "Creates MCPServer and MCPGatewayBinding resources in their namespaces"
        admin = person "Cluster Administrator" "Enables the MCP lifecycle module through the platform"

        moduleOp = softwareSystem "mcp-lifecycle-module-operator" "ODH module operator that deploys, reconciles and removes the MCP Lifecycle Operator operand" {
            manager = container "Module Operator Manager" "Reconciles MCPLifecycleOperator/default; renders and SSA-applies the vendored operand bundle; GC; readiness; conversion health; storage migration" "Go, controller-runtime"
            renderer = container "KustomizeProvider" "Embedded operand YAML with manifestival transforms (label, namespace, image, TLS env, NetworkPolicy posture)" "Go, manifestival"
            gwDiscovery = container "Gateway Discovery" "Discovers MCPGatewayExtension and Gateway listeners for status.availableMCPGateways" "Go, dynamic client"
            tlsWatcher = container "SecurityProfileWatcher" "Restarts the manager when the cluster TLS profile changes" "Go"
            operand = container "MCP Lifecycle Operator (operand)" "Reconciles MCPServer / MCPGatewayBinding; serves conversion and validating webhooks on 9443, metrics on 8443" "Go, quay.io/opendatahub/odh-mcp-lifecycle-operator"
        }

        rhods = softwareSystem "rhods-operator" "ODH/RHOAI platform operator; creates the MCPLifecycleOperator CR and platform ConfigMap" "Internal ODH"
        kubeApi = softwareSystem "Kubernetes API Server" "Cluster control plane" "External"
        openshiftConfig = softwareSystem "OpenShift APIServer config" "Cluster TLS security profile" "External"
        certManager = softwareSystem "cert-manager" "Issues operand webhook and metrics serving certs" "External"
        svm = softwareSystem "Storage Version Migrator" "Re-encodes stored MCPServers at v1" "External"
        kuadrant = softwareSystem "Kuadrant MCP Gateway" "MCPGatewayExtension / MCPServerRegistration" "External"
        gatewayApi = softwareSystem "Gateway API" "Gateways and HTTPRoutes" "External"
        prometheus = softwareSystem "OpenShift Monitoring" "Prometheus scraping via ServiceMonitor" "External"

        admin -> rhods "Enables module"
        rhods -> moduleOp "Creates MCPLifecycleOperator CR, ConfigMap; injects env; reads status/distribution" "HTTPS/6443 via kube-apiserver"
        user -> kubeApi "Creates/updates MCPServer" "HTTPS/6443, user token"
        kubeApi -> operand "Conversion and validating webhooks" "HTTPS/443->9443, cert-manager TLS"

        manager -> renderer "Renders operand manifests"
        manager -> gwDiscovery "Refreshes gateway status"
        tlsWatcher -> manager "Cancels context on TLS profile change"
        manager -> kubeApi "Watch, SSA apply, GC, status patch" "HTTPS/6443, SA token"
        manager -> operand "Deploys and manages" "SSA"
        manager -> openshiftConfig "Reads TLS profile" "HTTPS/6443"
        manager -> certManager "Checks CRD presence; applies Certificate/Issuer" "HTTPS/6443"
        manager -> svm "Creates StorageVersionMigration mcpservers-v1" "HTTPS/6443"
        manager -> prometheus "Applies ServiceMonitor" "HTTPS/6443"
        gwDiscovery -> kuadrant "Watches MCPGatewayExtension" "HTTPS/6443"
        gwDiscovery -> gatewayApi "Reads Gateway listeners" "HTTPS/6443"
        operand -> kuadrant "Manages MCPServerRegistration" "HTTPS/6443"
        operand -> gatewayApi "Manages HTTPRoute" "HTTPS/6443"
        certManager -> operand "Provides mcplo-* TLS secrets"
        prometheus -> operand "Scrapes /metrics" "HTTPS/8443, Bearer token"
    }

    views {
        systemContext moduleOp "SystemContext" {
            include *
            autoLayout
        }

        container moduleOp "Containers" {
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
