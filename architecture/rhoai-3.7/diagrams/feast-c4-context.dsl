workspace {
    model {
        dataScientist = person "Data Scientist" "Defines features and builds training datasets with the Feast SDK in workbenches and pipelines"
        platformAdmin = person "Platform Admin" "Enables Feature Store / Data Registry and creates FeatureStore CRs"
        agent = person "LLM Agent" "Queries features through the Feast MCP server"

        feast = softwareSystem "Feast (RHOAI Feature Store)" "Feature registry, materialization and online/offline feature serving; also backs the RHOAI Data Registry" {
            operator = container "feast-operator" "Reconciles FeatureStore CRs into Feast servers, Services, Routes, RBAC, NetworkPolicies, HPA/PDB, CronJobs, ServiceMonitors; Notebook ConfigMaps; Data Registry mode" "Go, controller-runtime"
            registry = container "Registry Server" "Feature definitions; gRPC 6570/6571 and REST 6572/6573" "Python, gRPC + FastAPI"
            online = container "Online Feature Server" "Low-latency get-online-features, push, materialize; 6566/6567" "Python, FastAPI"
            offline = container "Offline Feature Server" "Historical retrieval; 8815/8816" "Python, Arrow Flight"
            ui = container "UI Server" "Feast web UI; 8888/8443; no auth" "Python, FastAPI + React"
            mcp = container "MCP Server" "Model Context Protocol tools; 8100/8101 (8000 standalone)" "Python, FastMCP"
            lineage = container "Lineage Server" "OpenLineage APIs; 6580/6581" "Python"
            cron = container "Feast CronJob" "Scheduled feast apply / materialize-incremental via oc exec" "ose-cli"
            dataRegistry = container "Data Registry Server" "Partial Iceberg REST catalog with server-side SAR; 127.0.0.1:6572" "Python, FastAPI"
            kubeRbacProxy = container "kube-rbac-proxy" "TokenReview + SAR in front of Data Registry; 8443 TLS" "Go sidecar"
            sdk = container "Feast Python SDK / CLI" "feast CLI and FeatureStore class" "Python library"
        }

        k8s = softwareSystem "Kubernetes / OpenShift API" "CRDs, resource CRUD, TokenReview, SubjectAccessReview" "External"
        rhods = softwareSystem "rhods-operator" "Deploys feast-operator and sets image params / OIDC issuer" "Internal ODH"
        dashboard = softwareSystem "odh-dashboard" "Feature Store UI and Data Registry module (Go BFF)" "Internal ODH"
        notebooks = softwareSystem "Kubeflow Notebooks" "Workbenches labelled for Feast integration" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Feature/model usage shown in UI" "Internal ODH"
        prometheus = softwareSystem "Prometheus / UWM" "Metrics scraping via ServiceMonitor" "Internal ODH"
        raySpark = softwareSystem "KubeRay / Spark Operator" "Batch compute engines for materialization" "Internal ODH"
        serviceCA = softwareSystem "OpenShift service-CA" "Serving certificates" "Internal ODH"
        postgres = softwareSystem "PostgreSQL" "Registry/online/offline store; Data Registry metadata" "External"
        redis = softwareSystem "Redis / Valkey" "Online store" "External"
        objectStore = softwareSystem "S3 / GCS / Azure Blob and warehouses" "Offline data (Spark, Snowflake, BigQuery, Trino, ...)" "External"
        idp = softwareSystem "OIDC IdP" "JWKS for OIDC authz" "External"
        openLineage = softwareSystem "OpenLineage consumer" "Receives lineage events" "External"

        platformAdmin -> k8s "Creates FeatureStore CR" "HTTPS/6443"
        dataScientist -> sdk "Uses in workbenches / pipelines"
        dataScientist -> ui "Browses features" "HTTPS/443 Route (reencrypt)"
        agent -> mcp "MCP tools" "HTTP(S)/8101"

        rhods -> operator "Deploys and configures"
        operator -> k8s "Watches CRs, reads Secrets, creates resources, pods/exec" "HTTPS/6443"
        operator -> registry "Creates and configures (FEATURE_STORE_YAML_BASE64)"
        operator -> dataRegistry "Deploys in Data Registry mode"
        operator -> notebooks "Watches Notebook CRs, writes client ConfigMaps"
        cron -> k8s "pods/exec feast apply / materialize" "HTTPS/WSS 6443"

        sdk -> registry "Registry calls" "gRPC/443 TLS"
        sdk -> online "Online features" "HTTPS/443"
        sdk -> offline "Historical retrieval" "Arrow Flight/443 TLS"
        online -> registry "Registry refresh" "gRPC/6571 TLS, intra-comm JWT"
        offline -> registry "Registry reads" "gRPC TLS"
        ui -> registry "Registry reads"
        mcp -> online "Feature retrieval"
        online -> k8s "TokenReview / SAR" "HTTPS/6443"
        online -> idp "JWKS" "HTTPS/443"
        online -> redis "Online features" "TCP/6379"
        online -> postgres "Online features" "TCP/5432"
        offline -> objectStore "Historical data" "HTTPS/443"
        registry -> postgres "Registry persistence" "TCP/5432"
        online -> raySpark "Materialization compute"
        ui -> mlflow "Model usage" "HTTPS/443"
        lineage -> openLineage "Lineage events" "HTTPS/443"

        dashboard -> kubeRbacProxy "Data Registry REST" "HTTPS/443 Route → 8443"
        dashboard -> registry "Feature Store browsing" "HTTPS"
        kubeRbacProxy -> k8s "TokenReview + SAR" "HTTPS/6443"
        kubeRbacProxy -> dataRegistry "Proxied requests" "HTTP loopback 6572"
        dataRegistry -> k8s "SAR per namespace/resource" "HTTPS/6443"
        dataRegistry -> postgres "Catalog metadata" "TCP/5432"

        prometheus -> online "Scrapes /metrics" "HTTP/8000"
        prometheus -> operator "Scrapes /metrics" "HTTPS/8443"
        serviceCA -> registry "Issues serving certs"
    }

    views {
        systemContext feast "SystemContext" {
            include *
            autoLayout
        }

        container feast "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape Person
                background #08427b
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
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
