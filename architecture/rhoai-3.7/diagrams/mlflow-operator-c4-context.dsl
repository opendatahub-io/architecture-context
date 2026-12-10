workspace {
    model {
        admin = person "Cluster Admin" "Creates and configures the cluster-scoped MLflow CR"
        dataScientist = person "Data Scientist" "Tracks experiments, models and traces via MLflow SDK/UI"

        mlflowOperator = softwareSystem "mlflow-operator" "Reconciles the singleton MLflow CR into a gateway-exposed, workspace-aware MLflow service" {
            manager = container "Operator manager" "Hosts MLflowReconciler, MLflowOperatorReconciler (feature-gated) and NamespaceRBACReconciler; renders embedded Helm chart" "Go, controller-runtime v0.25.1, Helm v3.19.2"
            tracking = container "MLflow tracking server" "MLflow 3.17 with kubernetes-auth plugin and Kubernetes workspace provider; 8443/TCP HTTPS" "Python, uvicorn"
            artifacts = container "MLflow artifacts server" "Optional metadata-aware artifact serving at /mlflow-artifacts; 8443/TCP HTTPS" "Python, uvicorn"
            jobs = container "Migration Job and CronJobs" "DB schema migration; GC, trace archival and SQL trace rollups" "Kubernetes Job/CronJob"
        }

        rhods = softwareSystem "rhods-operator" "Deploys the operator, owns MLflowOperator CR and odh-mlflowoperator-config ConfigMap" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "Consumer of the MLflow API" "Internal RHOAI"
        gateway = softwareSystem "data-science-gateway" "Platform Gateway API gateway in openshift-ingress" "Internal RHOAI"
        authCR = softwareSystem "Platform Auth CR" "services.platform.opendatahub.io auth: allowedGroups / adminGroups" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "API server, RBAC, SelfSubjectAccessReview" "External"
        console = softwareSystem "OpenShift Console" "ConsoleLink application menu" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Issues serving certificates" "External"
        prometheus = softwareSystem "Prometheus / platform monitoring" "Scrapes operator and MLflow metrics" "External"
        db = softwareSystem "PostgreSQL / MySQL" "MLflow backend and registry store (SQLite on PVC by default)" "External"
        objStore = softwareSystem "Object storage" "S3 / GCS / Azure / MinIO / SeaweedFS for artifacts and trace archives" "External"

        admin -> k8s "Creates MLflow CR" "HTTPS/6443"
        dataScientist -> gateway "Uses MLflow UI/API" "HTTPS/443, Bearer token"
        dashboard -> gateway "Calls MLflow API" "HTTPS/443"
        gateway -> tracking "Routes /mlflow" "HTTPS/8443"
        gateway -> artifacts "Routes /mlflow-artifacts" "HTTPS/8443"
        rhods -> manager "Deploys and configures" "Kubernetes API"
        manager -> k8s "Watches and applies operands, HTTPRoute, ConsoleLink, ServiceMonitor, RoleBindings" "HTTPS/6443, SA token"
        manager -> authCR "Reads groups" "HTTPS/6443"
        manager -> console "Creates ConsoleLink" "Kubernetes API"
        manager -> gateway "Attaches HTTPRoutes" "Kubernetes API"
        tracking -> k8s "SelfSubjectAccessReview, workspace listing, MLflowConfig" "HTTPS/6443"
        artifacts -> k8s "SelfSubjectAccessReview" "HTTPS/6443"
        tracking -> db "Reads/writes metadata" "SQL 5432/3306"
        artifacts -> db "Reads/writes metadata" "SQL 5432/3306"
        jobs -> db "Migrations, rollups" "SQL 5432/3306"
        tracking -> objStore "Reads/writes artifacts" "HTTPS/443"
        artifacts -> objStore "Reads/writes artifacts" "HTTPS/443"
        jobs -> artifacts "GC artifact deletion" "HTTPS/8443"
        serviceCa -> tracking "Issues mlflow-tls"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443, TokenReview+SAR"
        prometheus -> tracking "Scrapes /metrics" "HTTPS/8443"
    }

    views {
        systemContext mlflowOperator "SystemContext" {
            include *
            autoLayout
        }

        container mlflowOperator "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
        }
    }
}
