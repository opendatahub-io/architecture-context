workspace "argo-workflows (RHOAI 3.7)" "Kubernetes-native workflow engine; execution backend for Data Science Pipelines" {
    model {
        dataScientist = person "Data Scientist" "Runs pipelines via Data Science Pipelines"

        argo = softwareSystem "argo-workflows" "Reconciles argoproj.io/v1alpha1 Workflow CRs into DAG/step pods" {
            controller = container "workflow-controller" "Reconciles Workflow/CronWorkflow/WorkflowTemplate CRs; leader-elected; GC, TTL, archive; metrics :9090, healthz :6060" "Go Controller (UBI 10, UID 8737)"
            argoexec = container "argoexec" "Init/wait/emissary executor injected into every workflow pod; artifacts, logs, output params; writes WorkflowTaskResult" "Go executor (UBI 10, UID 2000)"
            agent = container "argoexec agent pod" "Executes HTTP/plugin templates from WorkflowTaskSet" "Go executor"
            argoServer = container "argo-server" "gRPC + REST API and UI on 2746 - upstream only, not built by RHOAI" "Go API server" "Upstream"
        }

        dspo = softwareSystem "data-science-pipelines-operator" "Deploys workflow-controller per DSPA and sets executor image (inferred)" "Internal RHOAI"
        dspApi = softwareSystem "DSP / KFP API server" "Compiles pipelines into Workflow CRs and tracks run status (inferred)" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "CRs, pods, PDBs, ConfigMaps, leases, events" "External"
        objectStore = softwareSystem "Object Storage (S3/MinIO)" "Pipeline artifact repository configured by DSPA" "External"
        altStores = softwareSystem "Alternative artifact stores" "GCS, Azure Blob, Alibaba OSS, HDFS, Git, HTTP" "External"
        archiveDb = softwareSystem "Archive DB (optional)" "PostgreSQL / MySQL / MariaDB workflow archive and node-status offload" "External"
        prometheus = softwareSystem "Prometheus" "Scrapes controller metrics" "External"
        userHttp = softwareSystem "User HTTP endpoints" "Targets of HTTP templates" "External"

        dataScientist -> dspApi "Submits pipeline runs"
        dspo -> controller "Deploys and configures"
        dspApi -> k8s "Creates Workflow CRs" "HTTPS/6443"
        controller -> k8s "Watches CRs; creates Pods, PDBs, ConfigMaps, WorkflowTaskSets; leases" "HTTPS/WSS 6443, argo SA token"
        argoexec -> k8s "Creates/patches WorkflowTaskResult" "HTTPS/6443, pod SA token"
        agent -> k8s "Patches WorkflowTaskSet status" "HTTPS/6443"
        argoexec -> objectStore "Reads input / writes output artifacts and logs" "HTTPS or HTTP 443/9000, access key"
        argoexec -> altStores "Alternative artifact drivers" "HTTPS/RPC/SSH 443, 8020, 22"
        agent -> userHttp "HTTP template calls" "HTTP/HTTPS, optional skip-verify"
        controller -> archiveDb "Archive / offload (optional)" "Postgres 5432 / MySQL 3306"
        prometheus -> controller "Scrapes /metrics" "HTTP/9090, no auth"
        argoServer -> k8s "Proxies API with caller or server token (upstream only)" "HTTPS/6443"
    }

    views {
        systemContext argo "SystemContext" {
            include *
            autoLayout
        }

        container argo "Containers" {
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
            element "Upstream" {
                background #e8e8e8
                border dashed
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
        }
    }
}
