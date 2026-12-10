workspace "TrustyAI Explainability (RHOAI 3.7)" "C4 context for the Java TrustyAI service (legacy/transitional in RHOAI 3.7)" {
    model {
        user = person "Data Scientist / ML Engineer" "Configures fairness and drift monitoring for deployed models"

        trustyai = softwareSystem "TrustyAI Explainability Service" "Java/Quarkus service for fairness, drift and explainability metrics; publishes trustyai_* gauges" {
            api = container "REST API" "Metrics (fairness/drift/identity), info, data upload; explainers disabled in RHOAI" "Quarkus REST, 8080/TCP HTTP"
            consumer = container "Inference Consumers" "ConsumerEndpoint (/consumer/kserve/v2) and CloudEventConsumer (/)" "Quarkus REST + Funqy Knative events"
            scheduler = container "Prometheus Scheduler/Publisher" "Recomputes registered metrics on service.metrics-schedule; exposes /q/metrics" "Quarkus Scheduler + Micrometer"
            storage = container "Storage Layer" "Memory, PVC (CSV), MinIO, Hibernate (MariaDB/MySQL)" "CDI beans"
            core = container "explainability-core" "SPD, DIR, drift tests, LIME/SHAP/CF explainers" "Java library"
            connectors = container "explainability-connectors" "KServe v1 HTTP / v2 gRPC prediction providers" "Java library"
            krp = container "kube-rbac-proxy sidecars" "TLS termination (8443, 4443) and SubjectAccessReview auth; injected by operator" "Go sidecar" "Sidecar"
        }

        operator = softwareSystem "trustyai-service-operator" "Deploys service from TrustyAIService CR; Route, sidecars, ServiceMonitor, NetworkPolicy" "Internal RHOAI"
        modelmesh = softwareSystem "ModelMesh Serving" "Sends inference payloads via payloadProcessors" "Internal RHOAI"
        kserve = softwareSystem "KServe" "InferenceService logger emits CloudEvents; model servers" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "Bias/fairness metric configuration UI" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus (User Workload Monitoring)" "Scrapes trustyai_* metrics" "Internal RHOAI"
        pytrusty = softwareSystem "trustyai-service (Python)" "Successor implementation shipped in RHOAI 3.7 bundle" "Internal RHOAI"
        database = softwareSystem "MariaDB / MySQL" "DATABASE storage backend" "External"
        minio = softwareSystem "MinIO / S3" "MINIO storage backend" "External"
        router = softwareSystem "OpenShift Router" "Route with reencrypt TLS" "External"

        user -> dashboard "Configures bias metrics"
        user -> router "Calls metrics API" "HTTPS/443 Bearer token"
        dashboard -> router "REST" "HTTPS/443"
        router -> krp "Reencrypt" "HTTPS/8443 service-CA TLS"
        krp -> api "Authorized requests (loopback)" "HTTP"
        krp -> consumer "Unauthenticated ingestion paths" "HTTP 4443->8080"
        modelmesh -> krp "POST /consumer/kserve/v2" "HTTPS/443->4443, no auth"
        kserve -> krp "CloudEvents POST /" "HTTPS/443->4443, no auth"
        prometheus -> scheduler "Scrapes /q/metrics" "HTTP/8080"
        operator -> trustyai "Deploys and configures" "Kubernetes API"
        api -> scheduler "Registers metric requests"
        consumer -> storage "Persists reconciled inference data"
        scheduler -> storage "Reads data batches"
        scheduler -> core "Computes metrics"
        api -> core "Explanations (ODH only)"
        api -> connectors "Model predictions (ODH only)"
        connectors -> kserve "ModelInfer (ODH only)" "gRPC plaintext"
        storage -> database "JDBC" "Optional TLS verify-ca"
        storage -> minio "S3 API" "HTTP(S)"
        pytrusty -> trustyai "Supersedes in RHOAI 3.7"
    }

    views {
        systemContext trustyai "SystemContext" {
            include *
            autoLayout
        }

        container trustyai "Containers" {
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
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Sidecar" {
                background #9cc3ef
                color #000000
            }
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
