workspace {
    model {
        user = person "Data Scientist" "Creates Ray clusters and submits distributed jobs from notebooks or scripts"

        codeflareSdk = softwareSystem "CodeFlare SDK" "Python client library for managing KubeRay RayCluster/RayJob resources, optionally queued through Kueue" {
            facade = container "Codeflare facade" "Single entrypoint; SDKConfig, ClusterHandler, JobHandler; namespace resolution" "Python"
            authModule = container "Kubernetes auth" "kube-authkit authentication, scoped ApiClient via ContextVar, CA bundle handling, deprecated auth adapters" "Python"
            clusterModule = container "ray.cluster" "Builds ray.io/v1 RayCluster specs, server-side apply, dashboard URL resolution, status/wait_ready" "Python"
            jobsModule = container "ray.rayjobs" "Builds and submits ray.io/v1 RayJob CRs, packages local files into owner-referenced Secrets" "Python"
            jobClient = container "ray.client" "RayJobClient wrapper around Ray JobSubmissionClient" "Python"
            kueueModule = container "common.kueue" "LocalQueue discovery, WorkloadPriorityClass validation, RHOAI/RHBoK Kueue detection" "Python"
            certModule = container "generate_cert" "Signs RSA-3072 client mTLS certs with the KubeRay cluster CA" "Python / cryptography"
            widgets = container "Widgets" "Jupyter ipywidgets UI for cluster apply/delete/list" "Python / ipywidgets"
            migration = container "Migration script" "RHOAI 2.x to 3.x RayCluster backup and migration CLI" "Python"
        }

        k8sApi = softwareSystem "Kubernetes API Server" "Authorizes and persists all SDK resource operations" "External"
        oidc = softwareSystem "OIDC Provider" "Optional identity provider for kube-authkit" "External"
        kuberay = softwareSystem "KubeRay" "Reconciles RayCluster/RayJob; provisions CA secret, head service and dashboard HTTPRoute" "Internal ODH"
        kueue = softwareSystem "Kueue" "Queue admission, priority and workload status" "Internal ODH"
        odhOperator = softwareSystem "opendatahub-operator / rhods-operator" "DataScienceCluster and GatewayConfig" "Internal ODH"
        gateway = softwareSystem "RHOAI Data-Science Gateway" "Exposes Ray dashboard at /ray/<ns>/<cluster>" "Internal ODH"
        rayCluster = softwareSystem "Ray Cluster" "Ray head and workers (client 10001/TCP, dashboard 8265/TCP)" "Internal ODH"
        notebooks = softwareSystem "Workbench Images (notebooks)" "Distribution vehicle for the SDK" "Internal ODH"
        olm = softwareSystem "OLM" "OperatorCondition for Red Hat Build of Kueue detection" "External"

        user -> codeflareSdk "Uses Python API in notebook"
        user -> facade "Calls Codeflare().clusters / .jobs"
        user -> widgets "Interacts with UI widgets"
        notebooks -> codeflareSdk "Ships as pip dependency"

        facade -> authModule "Authenticates and binds ApiClient"
        facade -> clusterModule "Cluster lifecycle"
        facade -> jobsModule "Job lifecycle"
        widgets -> clusterModule "Apply/delete/list"
        clusterModule -> kueueModule "Queue labels"
        jobsModule -> kueueModule "Queue labels"
        clusterModule -> certModule "Generates TLS certs"
        clusterModule -> jobClient "Submits dashboard jobs"

        authModule -> k8sApi "REST calls with user credentials" "HTTPS/6443 TLS"
        authModule -> oidc "Token acquisition" "HTTPS/443"
        clusterModule -> k8sApi "Server-side apply RayCluster; HTTPRoute/Route/GatewayConfig lookups" "HTTPS/6443"
        jobsModule -> k8sApi "Create RayJob and files Secret" "HTTPS/6443"
        certModule -> k8sApi "Reads cluster CA secret (incl. private key)" "HTTPS/6443"
        kueueModule -> k8sApi "Reads LocalQueue, Workload, WorkloadPriorityClass, DSC, OperatorCondition" "HTTPS/6443"
        jobClient -> gateway "Ray Jobs REST API with Bearer token" "HTTPS/443"
        certModule -> rayCluster "ray:// client sessions" "gRPC/10001 mTLS"
        migration -> k8sApi "Backup and migrate RayClusters" "HTTPS/6443"

        codeflareSdk -> k8sApi "Manages CRs and Secrets" "HTTPS/6443"
        codeflareSdk -> kuberay "Creates RayCluster / RayJob CRs"
        codeflareSdk -> kueue "Reads queues; labels workloads"
        codeflareSdk -> odhOperator "Reads DataScienceCluster, GatewayConfig"
        codeflareSdk -> gateway "Ray Jobs API / dashboard" "HTTPS/443"
        codeflareSdk -> rayCluster "Interactive Ray client" "gRPC/10001 mTLS"
        codeflareSdk -> olm "Reads OperatorCondition"
        codeflareSdk -> oidc "Optional token acquisition" "HTTPS/443"

        kuberay -> rayCluster "Creates and manages"
        kueue -> kuberay "Admits / unsuspends RayJobs"
        gateway -> rayCluster "Proxies dashboard" "HTTP/8265"
    }

    views {
        systemContext codeflareSdk "SystemContext" {
            include *
            autoLayout
        }

        container codeflareSdk "Containers" {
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
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
