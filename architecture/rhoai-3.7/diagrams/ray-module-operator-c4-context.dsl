workspace "ray-module-operator" "Ray module operator for RHOAI 3.7" {
    model {
        platformAdmin = person "Platform / Cluster Admin" "Enables Ray in the DataScienceCluster and manages cluster TLS profile"
        dataScientist = person "Data Scientist" "Creates RayClusters and RayJobs from Workbenches or kubectl"

        rayModule = softwareSystem "ray-module-operator" "Module operator that reconciles the Ray/default-ray CR and installs, configures, reports status for and removes the KubeRay operator" {
            manager = container "Controller Manager" "controller-runtime manager; leader election; metrics 8443/TCP HTTPS; probes 8081/TCP" "Go 1.26 Operator"
            reconciler = container "Ray Reconciler" "Action pipeline: management state, render, cert-manager check, SCC filter, SSA deploy, status, GC, finalizer" "odh-platform-utilities framework"
            tlsWatcher = container "TLS Profile Watcher" "Watches APIServer TLS profile/adherence; triggers graceful restart" "controller-runtime runnable"
            notebookRbac = container "Notebook ClusterRole Manager" "Maintains stable ClusterRole ray for Workbenches" "Go"
            manifests = container "Embedded KubeRay Manifests" "KubeRay 1.7.1 kustomize snapshot at /opt/manifests/kuberay, rendered with overlay openshift" "Kustomize"
        }

        platformOperator = softwareSystem "Platform Operator (rhods-operator)" "Deploys the module, creates Ray/default-ray, projects applicationsNamespace/podMonitor, writes odh-ray-config, supplies RELATED_IMAGE_*" "Internal RHOAI"
        kuberay = softwareSystem "KubeRay Operator (operand)" "RayCluster/RayJob/RayService/RayCronJob controllers and RayCluster admission webhooks" "Internal RHOAI"
        workbenches = softwareSystem "Workbenches (odh-notebook-controller)" "Binds ClusterRole ray to Notebook ServiceAccounts" "Internal RHOAI"
        gatewayApi = softwareSystem "Platform Gateway (Gateway API)" "Ray dashboard HTTPRoutes created by KubeRay" "Internal RHOAI"
        kubeRbacProxy = softwareSystem "odh-kube-rbac-proxy" "Sidecar image passed to KubeRay for dashboard auth" "Internal RHOAI"

        k8sApi = softwareSystem "Kubernetes API Server" "All reconciliation, watches, SSA apply" "External"
        certManager = softwareSystem "cert-manager" "Issuer/Certificate for KubeRay webhook cert and Ray mTLS (hard dependency)" "External"
        openshiftConfig = softwareSystem "OpenShift APIServer Config" "Cluster TLS security profile and adherence policy" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Issues kuberay-operator-metrics-tls" "External"
        prometheus = softwareSystem "Prometheus / User Workload Monitoring" "Scrapes module and operand metrics; Ray PodMonitors" "External"

        platformAdmin -> platformOperator "Enables Ray via DataScienceCluster"
        platformAdmin -> openshiftConfig "Sets tlsSecurityProfile"
        dataScientist -> k8sApi "Creates RayCluster / RayJob" "HTTPS/6443"
        dataScientist -> workbenches "Uses notebooks"

        platformOperator -> rayModule "Creates Ray/default-ray CR, odh-ray-config ConfigMap" "CRD via HTTPS/6443"
        rayModule -> k8sApi "Watches, SSA apply, status patch, GC" "HTTPS/6443 TLS 1.2+, SA token"
        rayModule -> kuberay "Installs, upgrades, reports status and removes" "SSA via kube-apiserver"
        rayModule -> certManager "Checks CRDs; applies Issuer/Certificate" "HTTPS/6443"
        rayModule -> openshiftConfig "Watches TLS profile" "HTTPS/6443"
        rayModule -> workbenches "Provides ClusterRole ray (named contract)"
        rayModule -> kubeRbacProxy "Passes image to operand" "RELATED_IMAGE env"
        prometheus -> rayModule "Scrapes /metrics" "HTTPS/8443 Bearer token"
        k8sApi -> kuberay "RayCluster admission webhooks" "HTTPS/443->9443"
        kuberay -> gatewayApi "Creates dashboard HTTPRoutes/ReferenceGrants"
        kuberay -> certManager "Webhook serving cert, Ray mTLS"
        serviceCa -> kuberay "Issues metrics TLS cert"
        prometheus -> kuberay "Scrapes operand metrics" "HTTPS/8443"

        platformOperator -> manager "Sets RELATED_IMAGE_* env, deploys"
        manager -> reconciler "Runs"
        manager -> tlsWatcher "Runs"
        reconciler -> manifests "Copies to /tmp, applies params, renders"
        reconciler -> notebookRbac "Invokes"
        reconciler -> k8sApi "SSA apply operands, patch Ray.status, GC" "HTTPS/6443"
        reconciler -> certManager "HasCRD check"
        tlsWatcher -> openshiftConfig "Watches profile/adherence" "HTTPS/6443"
        notebookRbac -> k8sApi "CreateOrUpdate ClusterRole ray" "HTTPS/6443"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443"
    }

    views {
        systemContext rayModule "SystemContext" {
            include *
            autoLayout
        }

        container rayModule "Containers" {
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
                background #6fa8dc
                color #ffffff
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
