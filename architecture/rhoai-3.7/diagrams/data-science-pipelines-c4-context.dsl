workspace "Data Science Pipelines (RHOAI 3.7)" "C4 model generated from architecture/rhoai-3.7/data-science-pipelines.md" {
    model {
        dataScientist = person "Data Scientist" "Authors and submits KFP v2 pipelines from workbenches or the dashboard"

        dsp = softwareSystem "Data Science Pipelines" "Kubeflow Pipelines v2 backend built for RHOAI. One stack per DSPA namespace." {
            apiServer = container "ml-pipeline API Server" "KFP v2 gRPC (8887) and REST (8888) APIs, Argo compiler, PipelineVersion webhook (8443), MLflow run plugin" "Go, odh-ml-pipelines-api-server-v2"
            persistenceAgent = container "Persistence Agent" "Watches Argo Workflows and ScheduledWorkflows, reports status to API server, GCs finished workflows" "Go informer controller, odh-ml-pipelines-persistenceagent-v2"
            scheduledWorkflow = container "ScheduledWorkflow Controller" "Reconciles ScheduledWorkflow CRs and creates runs on cron/periodic triggers. /metrics on 9090" "Go informer controller, odh-ml-pipelines-scheduledworkflow-v2"
            driver = container "Driver" "Per-task Argo step: resolves inputs, cache lookup, computes executor pod spec" "Go CLI, odh-ml-pipelines-driver"
            launcher = container "Launcher" "Wraps user container, artifact I/O, publishes executions to MLMD" "Go CLI, odh-ml-pipelines-launcher"
        }

        dspo = softwareSystem "data-science-pipelines-operator" "Renders per-namespace DSPA stack: Route, auth proxy, MariaDB, Minio, MLMD, TLS" "Internal RHOAI"
        rhodsOperator = softwareSystem "rhods-operator" "Enables the aipipelines component and deploys DSPO" "Internal RHOAI"
        dashboard = softwareSystem "odh-dashboard" "Pipelines UI in RHOAI" "Internal RHOAI"
        argo = softwareSystem "Argo Workflows" "Workflow execution engine (opendatahub-io fork)" "Internal RHOAI"
        mlmd = softwareSystem "ML Metadata (MLMD)" "Lineage and metadata gRPC store" "Internal RHOAI"
        mlflow = softwareSystem "MLflow" "Optional experiment and run tracking" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus" "User-workload monitoring" "Internal RHOAI"

        k8s = softwareSystem "Kubernetes API" "CRDs, TokenReview, SubjectAccessReview, pod logs" "External"
        db = softwareSystem "MariaDB / MySQL / PostgreSQL" "Pipelines, runs, experiments metadata" "External"
        objectStore = softwareSystem "S3-compatible Object Store" "Minio or customer S3 for pipeline packages and artifacts" "External"

        dataScientist -> dsp "Submits pipelines via KFP SDK" "HTTPS/443 via DSPA Route, Bearer token"
        dataScientist -> dashboard "Manages pipelines"
        dashboard -> apiServer "REST via DSPA route/proxy" "HTTPS/443"
        dataScientist -> apiServer "Uploads pipelines, creates runs" "HTTPS/443 to 8888"

        rhodsOperator -> dspo "Deploys"
        dspo -> dsp "Deploys images and wires config"

        apiServer -> k8s "Creates Workflows, ScheduledWorkflows, Pipeline CRs. TokenReview/SAR" "HTTPS/6443"
        apiServer -> db "Persists metadata" "MySQL/3306 or PostgreSQL/5432"
        apiServer -> objectStore "Stores pipeline packages, streams artifacts" "HTTP/9000 or HTTPS/443"
        apiServer -> mlmd "Reads artifact metadata" "gRPC/8080"
        apiServer -> mlflow "Links runs to experiments" "HTTPS/443"
        k8s -> apiServer "PipelineVersion admission" "HTTPS/8443"

        persistenceAgent -> k8s "Watches and GCs Workflows" "HTTPS/6443"
        persistenceAgent -> apiServer "Reports workflow status" "gRPC/8887, HTTP/8888, projected SA token"
        scheduledWorkflow -> k8s "Watches ScheduledWorkflows" "HTTPS/6443"
        scheduledWorkflow -> apiServer "Creates runs" "gRPC/8887"

        argo -> driver "Runs as workflow step"
        argo -> launcher "Runs in user container"
        k8s -> argo "Workflow events"
        driver -> mlmd "Records executions" "gRPC/8080"
        driver -> apiServer "Cache lookup" "gRPC/8887"
        launcher -> mlmd "Publishes artifacts" "gRPC/8080"
        launcher -> objectStore "Uploads/downloads artifacts" "HTTP/9000 or HTTPS/443"
        launcher -> apiServer "Cache and run reporting" "gRPC/8887"
        launcher -> mlflow "Logs metrics" "HTTPS/443"

        prometheus -> apiServer "Scrapes /metrics" "HTTP/8888"
        prometheus -> scheduledWorkflow "Scrapes /metrics" "HTTP/9090"
    }

    views {
        systemContext dsp "SystemContext" {
            include *
            autoLayout
        }

        container dsp "Containers" {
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
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
