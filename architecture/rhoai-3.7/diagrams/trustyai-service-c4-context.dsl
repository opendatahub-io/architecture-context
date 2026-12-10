workspace {
    model {
        user = person "Data Scientist / ML Engineer" "Configures fairness and drift monitoring for deployed models"

        trustyai = softwareSystem "TrustyAI Service" "Python REST service that ingests KServe/ModelMesh inference data, stores it, and computes fairness and drift metrics for Prometheus" {
            apiApp = container "API app" "Full REST API: metrics, /info, /data/upload, /q/metrics. 127.0.0.1:8081 HTTP (kube-rbac-proxy upstream) and 0.0.0.0:4443 HTTPS (no auth)" "Python, FastAPI on Hypercorn"
            healthApp = container "Health app" "Kubelet probes /q/health* and inference ingestion POST /, POST /consumer/kserve/v2 on 0.0.0.0:8080 HTTP, no auth" "Python, FastAPI on Hypercorn"
            scheduler = container "PrometheusScheduler" "Re-computes registered metric requests every 30s and publishes gauges" "Python asyncio task"
            storage = container "Storage layer" "Pluggable persistence: PVC/HDF5 (default), PostgreSQL, SQLite, MariaDB (deprecated)" "Python, SQLAlchemy, h5py"
            migration = container "Java PVC startup migration" "One-time copy of Java-service CSV data before the API listener opens" "Python startup routine"
            migrateCli = container "trustyai-migrate" "Offline migration CLI: PVC to DB, MariaDB to PostgreSQL" "Python console script"
            kubeRbacProxy = container "kube-rbac-proxy" "Sidecar: TokenReview + SubjectAccessReview in front of 8081" "Sidecar (operator-injected)" "Internal RHOAI"
        }

        operator = softwareSystem "trustyai-service-operator" "Deploys the pod, sidecar, Services, Routes, TLS/DB CA mounts and feature-flag env" "Internal RHOAI"
        kserve = softwareSystem "KServe" "Inference logger sends CloudEvents" "Internal RHOAI"
        modelmesh = softwareSystem "ModelMesh Serving" "Agent sends partial inference payloads" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "TrustyAI package: metric configuration, model metadata" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus / User-Workload Monitoring" "Scrapes fairness and drift gauges" "Internal RHOAI"
        postgres = softwareSystem "PostgreSQL" "Optional relational storage" "External"
        mariadb = softwareSystem "MariaDB" "Deprecated relational storage / migration source" "External"
        pvc = softwareSystem "Persistent Volume" "Default HDF5 storage and legacy Java CSV" "External"
        aipcc = softwareSystem "AIPCC base images / RHAI PyPI" "cpu-torch2.13-el9.8 base and hash-pinned wheels (build time)" "External"

        user -> dashboard "Configures monitoring"
        dashboard -> kubeRbacProxy "REST calls" "HTTPS, Bearer token"
        kubeRbacProxy -> apiApp "Forwards authorized requests" "HTTP 127.0.0.1:8081"
        prometheus -> kubeRbacProxy "Scrapes /q/metrics" "HTTPS, Bearer"
        prometheus -> apiApp "Alternative direct scrape /q/metrics" "HTTPS 4443, no auth"
        kserve -> healthApp "CloudEvents POST /" "HTTP 8080, no auth"
        modelmesh -> healthApp "POST /consumer/kserve/v2" "HTTP 8080, no auth"
        operator -> trustyai "Deploys and configures" "Deployment / env / Secret contract"

        healthApp -> storage "Persists inference data"
        apiApp -> storage "Reads/writes metadata, metrics, uploads"
        scheduler -> storage "Reads latest batch per model"
        scheduler -> apiApp "Publishes gauges"
        migration -> storage "Copies Java CSV data"

        storage -> pvc "HDF5 file I/O"
        storage -> postgres "SQL" "5432/TCP, TLS verify-full if CA else prefer"
        storage -> mariadb "SQL" "3306/TCP, TLS if CA else plaintext"
        migrateCli -> postgres "Migration target" "5432/TCP, TLS CA required unless opted out"
        migrateCli -> mariadb "Migration source" "3306/TCP"
        migrateCli -> pvc "Migration source"
        trustyai -> aipcc "Built from" "Konflux hermetic build"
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
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape Person
            }
        }
    }
}
