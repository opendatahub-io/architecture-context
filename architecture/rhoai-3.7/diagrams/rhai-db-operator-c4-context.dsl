workspace "rhai-db-operator" "RHOAI 3.7 shared PostgreSQL database service operator" {
    model {
        admin = person "Cluster Administrator" "Configures External DatabaseProviders and the platform"
        component = person "Platform Component Owner" "RHOAI service (model registry, Llama Stack/OGX, ...) that needs PostgreSQL"

        dbop = softwareSystem "rhai-db-operator" "Declarative PostgreSQL access for RHOAI components: providers, per-claim roles/databases/schemas, connection Secrets" {
            manager = container "Operator Manager" "Cobra CLI hosting controller-runtime manager; metrics 8443, health 8081, webhook 9443 (no handlers)" "Go 1.26, controller-runtime v0.25.1"
            dsRec = container "DatabaseService Reconciler" "Module status and release handshake; installs infrastructure CRDs and operand RBAC; manages default provider rhai-db" "Go controller"
            dpRec = container "DatabaseProvider Reconciler" "Renders Internal PostgreSQL manifests or validates External backends; reports reachability, version, TLS" "Go controller"
            claimRec = container "DatabaseClaim / SchemaClaim Reconcilers" "Provision roles, databases, schemas, grants, extensions; write connection Secrets" "Go controllers"
            pgLib = container "pkg/postgres" "pgx client factory, TLS config, safe DDL, credential redaction" "Go library (pgx v5)"
            internalPg = container "Internal PostgreSQL" "Single-instance StatefulSet per Internal provider, headless Service 5432, PVC, cert-manager TLS, generated NetworkPolicy" "rhel9/postgresql-16" "Database"
        }

        rhods = softwareSystem "rhods-operator" "Platform operator; enables the databaseservice module and creates DatabaseService" "Internal ODH"
        utils = softwareSystem "odh-platform-utilities" "Module reconciler framework" "Internal ODH"
        prom = softwareSystem "Prometheus / data-science-collector" "Scrapes operator metrics" "Internal ODH"
        k8s = softwareSystem "Kubernetes API Server" "Cluster control plane" "External"
        certManager = softwareSystem "cert-manager" "Issues Internal PostgreSQL and webhook certificates" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Metrics serving certificate and CA bundle" "External"
        extPg = softwareSystem "External PostgreSQL" "Administrator-managed PostgreSQL server" "External"

        rhods -> dbop "Creates DatabaseService default-db-operator, deploys module chart" "HTTPS/6443 via K8s API"
        admin -> dbop "Creates External DatabaseProvider + admin connection Secret" "kubectl / HTTPS 6443"
        component -> dbop "Creates DatabaseClaim / SchemaClaim, reads connection Secret" "HTTPS/6443"
        component -> internalPg "Connects as per-claim role" "PostgreSQL/5432, TLS per sslmode"
        component -> extPg "Connects as per-claim role" "PostgreSQL, per sslmode"
        prom -> manager "Scrapes /metrics" "HTTPS/8443, Bearer token"

        manager -> dsRec "Hosts"
        manager -> dpRec "Hosts"
        manager -> claimRec "Hosts"
        dpRec -> pgLib "Uses"
        claimRec -> pgLib "Uses"
        dpRec -> internalPg "Creates and owns manifests"
        pgLib -> internalPg "Provisioning DDL and health checks" "PostgreSQL/5432, TLS verify-full, admin password"
        pgLib -> extPg "Validation and provisioning" "PostgreSQL, per sslmode, admin password"
        manager -> k8s "Watches, CRUD, CRD install, leader election, TokenReview/SAR" "HTTPS/6443, SA token"
        dbop -> utils "Uses module framework" "Go library"
        dpRec -> certManager "Creates Issuer/Certificate" "HTTPS/6443"
        manager -> serviceCa "Uses metrics-server-cert" "Annotation"
    }

    views {
        systemContext dbop "SystemContext" {
            include *
            autoLayout
        }

        container dbop "Containers" {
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
                background #4a90e2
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
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
