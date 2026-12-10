workspace {
    model {
        user = person "Data Scientist / Platform User" "Creates connection types and connections; reads data via Arrow Flight"
        admin = person "Cluster Admin" "Creates the singleton DataConnectService CR and the dch-database-config Secret"

        dch = softwareSystem "Data Connect Hub" "Central data-connection metadata (tenant-scoped REST) and Arrow Flight data plane for RHOAI" {
            controller = container "dc-controller" "Reconciles DataConnectService, InitDataConnectionType, InitDataConnection; manages tenant/global RoleBindings; migrates Dashboard connections" "Go Operator (controller-runtime v0.25.3)"
            kubeRbacProxy = container "kube-rbac-proxy" "TLS termination on 8443; TokenReview + SAR with X-Tenant-Id namespace rewrite; injects x-remote-user/groups" "Go sidecar"
            rest = container "rest-service" "Tenant-scoped REST API /api/v1alpha1/data for connection types, connections, secret export, Flight registration" "Rust (actix-web)"
            flight = container "flight-service" "Arrow Flight gRPC data plane; in-process TokenReview + SAR data-store get; connectors to external stores" "Rust (tonic, arrow-flight 60.2)"
            sdk = container "Python SDK" "REST client library (not containerized)" "Python"
        }

        gateway = softwareSystem "odh-gateway" "Platform Gateway API ingress (opendatahub namespace)" "Internal ODH"
        dashboard = softwareSystem "ODH Dashboard" "Consumes DCH API; legacy connection Secrets/ConfigMaps migrated into DCH" "Internal ODH"
        odhOperator = softwareSystem "opendatahub-operator" "Provides opendatahub-dataconnecthub-config ConfigMap and platform Auth CR" "Internal ODH"
        serviceCa = softwareSystem "OpenShift service-ca" "Serving certificates and CA bundle injection" "Internal ODH"
        prometheus = softwareSystem "Prometheus" "Scrapes metrics via ServiceMonitor" "Internal ODH"
        k8s = softwareSystem "Kubernetes API" "TokenReview, SubjectAccessReview, Secrets, resource reconciliation" "External"
        postgres = softwareSystem "PostgreSQL metadata store" "User-provided shared metadata database (credentials_ref only, no secrets)" "External"
        dataStores = softwareSystem "External data stores" "S3, PostgreSQL/pgvector, Milvus, Elasticsearch, Neo4j, URI, Hugging Face, OCI" "External"
        otlp = softwareSystem "OTLP collector" "Optional trace export" "External"

        user -> gateway "REST and gRPC requests with Bearer token + X-Tenant-Id" "HTTPS/443"
        user -> sdk "Uses"
        sdk -> gateway "REST calls" "HTTPS/443"
        admin -> controller "Creates DataConnectService CR" "kubectl"
        gateway -> kubeRbacProxy "Routes /health, /api/v1alpha1/data/*" "HTTPS/8443 re-encrypt"
        gateway -> flight "Routes /arrow.flight.protocol.FlightService, /grpc.health.v1.Health" "gRPC TLS/8443"
        kubeRbacProxy -> k8s "TokenReview + SAR" "HTTPS/6443"
        kubeRbacProxy -> rest "Forwards with x-remote-user/groups" "HTTP/8080 loopback"
        rest -> postgres "Stores connection metadata" "PostgreSQL/5432 TLS"
        rest -> k8s "SAR (check_secret_access), Secret read/export" "HTTPS/6443"
        rest -> flight "Binary download and readiness" "gRPC TLS/8443"
        rest -> otlp "Traces (optional)" "gRPC/HTTP"
        flight -> k8s "TokenReview, SAR, Secret read" "HTTPS/6443"
        flight -> postgres "Resolves connections" "PostgreSQL/5432 TLS"
        flight -> dataStores "Reads and ingests data with tenant credentials" "HTTPS / native, TLS"
        controller -> k8s "Applies operand manifests, HTTPRoute, RBAC, NetworkPolicies; watches CRs, Namespaces, Secrets, Auth" "HTTPS/6443"
        controller -> kubeRbacProxy "Registers Flight, seeds connection types, migrates Dashboard connections" "HTTPS/8443"
        controller -> gateway "Attaches HTTPRoute" "Gateway API"
        controller -> dashboard "Migrates connection Secrets/ConfigMaps" "Kubernetes watch"
        odhOperator -> controller "Platform config and Auth CR groups" "ConfigMap / CR watch"
        serviceCa -> dch "Issues serving certs and CA bundles"
        prometheus -> dch "Scrapes /metrics" "HTTP/9090, HTTPS/8443"
        dashboard -> gateway "Consumes DCH REST API" "HTTPS/443"
    }

    views {
        systemContext dch "SystemContext" {
            include *
            autoLayout
        }

        container dch "Containers" {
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
