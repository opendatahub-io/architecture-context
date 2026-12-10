workspace "KubeRay (RHOAI 3.7)" "System context for the KubeRay operator as shipped in Red Hat OpenShift AI 3.7" {
    model {
        user = person "Data Scientist" "Creates RayClusters, RayJobs and RayServices from workbenches, the CodeFlare SDK or the dashboard"
        sre = person "Platform Administrator" "Enables the Ray component through the RHOAI operator"

        kuberay = softwareSystem "KubeRay Operator" "Manages lifecycle of Ray clusters, batch Ray jobs, Ray Serve services and scheduled Ray jobs, with RHOAI authentication, mTLS, NetworkPolicy and monitoring controllers" {
            webhook = container "Admission Webhook Server" "RayCluster mutating + validating webhooks enforcing the OpenShift security contract" "Go, controller-runtime, HTTPS :9443"
            upstreamControllers = container "Upstream Reconcilers" "RayCluster, RayJob, RayService and RayCronJob reconcilers; batch scheduler plugins" "Go, controller-runtime"
            mtlsController = container "RayClusterMTLSController" "Per-cluster cert-manager PKI for Ray gRPC mTLS" "Go"
            npController = container "NetworkPolicyController" "Head/worker deny-all NetworkPolicy with platform allowlist" "Go"
            authController = container "AuthenticationController" "kube-rbac-proxy config, OAuth SA, HTTPRoute to data-science-gateway, ReferenceGrant" "Go (RHOAI carry)"
            legacyController = container "LegacySecurityController" "Migrates annotation-based security to spec.tlsOptions / spec.networkPolicy" "Go (RHOAI carry)"
            podMonitorController = container "PodMonitorController" "Creates PodMonitor per RayCluster" "Go (RHOAI carry)"
            tlsWatcher = container "TLS Profile Watcher" "Restarts manager when APIServer TLS profile changes" "Go (RHOAI carry)"
            metrics = container "Metrics Server" "/metrics with TokenReview + SubjectAccessReview" "HTTPS, Service 8443"
        }

        rayCluster = softwareSystem "Ray Cluster (operand)" "Ray head and worker Pods in the user namespace; head exposes dashboard 8265, client 10001, GCS 6379; kube-rbac-proxy sidecar :8443" "Operand"

        k8s = softwareSystem "Kubernetes API Server" "Stores Ray CRs and owned resources; calls admission webhooks" "External"
        certManager = softwareSystem "cert-manager" "Issues webhook certificate and per-RayCluster mTLS PKI" "External"
        serviceCA = softwareSystem "OpenShift service-CA" "Issues operator metrics TLS certificate" "External"
        ocpConfig = softwareSystem "OpenShift APIServer config" "Cluster TLS security profile" "External"
        schedulers = softwareSystem "Batch Schedulers" "Volcano, scheduler-plugins, YuniKorn, Kubernetes WAS (optional)" "External"

        rhoaiOperator = softwareSystem "rhods-operator" "Deploys the config/openshift kustomize overlay and sets images" "Internal RHOAI"
        gateway = softwareSystem "data-science-gateway" "Platform Gateway in openshift-ingress; terminates TLS and authenticates users" "Internal RHOAI"
        monitoring = softwareSystem "Prometheus / OpenShift Monitoring" "Scrapes operator and Ray metrics" "Internal RHOAI"
        kueue = softwareSystem "Kueue" "Quota and admission through RayJob/RayCluster suspend" "Internal RHOAI"
        codeflare = softwareSystem "CodeFlare SDK / Workbenches" "User-facing client that creates Ray CRs" "Internal RHOAI"

        user -> codeflare "Uses"
        codeflare -> k8s "Creates RayCluster / RayJob CRs" "HTTPS/6443"
        user -> gateway "Opens Ray dashboard" "HTTPS/443, OAuth/OIDC"
        sre -> rhoaiOperator "Enables Ray component"
        rhoaiOperator -> kuberay "Deploys and configures"

        k8s -> webhook "Admission review" "HTTPS/443 → 9443"
        upstreamControllers -> k8s "Reconciles CRs, Pods, Services, Jobs" "HTTPS/6443, SA token"
        mtlsController -> certManager "Creates Issuer / Certificate CRs" "via Kubernetes API"
        npController -> k8s "Creates NetworkPolicies" "HTTPS/6443"
        authController -> gateway "Creates HTTPRoute + ReferenceGrant" "via Kubernetes API"
        legacyController -> k8s "Updates RayCluster spec" "HTTPS/6443"
        podMonitorController -> monitoring "Creates PodMonitor" "via Kubernetes API"
        tlsWatcher -> ocpConfig "Watches TLS profile" "HTTPS/6443"
        upstreamControllers -> rayCluster "Job submission/status, Serve deploy" "HTTP/8265 plaintext"
        upstreamControllers -> schedulers "Creates PodGroups / Workloads" "via Kubernetes API"
        monitoring -> metrics "Scrapes /metrics" "HTTPS/8443, Bearer"
        monitoring -> rayCluster "Scrapes Ray metrics" "HTTP/8080"
        gateway -> rayCluster "Routes /ray/<ns>/<cluster>" "HTTP/8265"
        serviceCA -> metrics "Provides TLS cert"
        certManager -> webhook "Provides serving cert"
        kueue -> k8s "Suspends / admits RayJobs"
    }

    views {
        systemContext kuberay "SystemContext" {
            include *
            autoLayout
        }

        container kuberay "Containers" {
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
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
            element "Operand" {
                background #f5a623
                color #000000
            }
        }
    }
}
