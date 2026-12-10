workspace {
    model {
        admin = person "Cluster Admin" "Installs the operator and creates the Kueue/cluster CR"
        user = person "Data Scientist / ML Engineer" "Submits batch and AI/ML jobs to LocalQueues"

        kueueOperator = softwareSystem "Red Hat build of Kueue Operator" "Installs, configures and lifecycle-manages Kueue via a singleton cluster-scoped Kueue CR" {
            operator = container "openshift-kueue-operator" "Reconciles Kueue/cluster into the operand (TargetConfigReconciler, log-level controller)" "Go, library-go controllercmd"
            operand = container "kueue-controller-manager" "Job queueing, quota admission, admission webhooks (9443), metrics (8443)" "Go, upstream Kueue 0.11.z"
            config = container "kueue-manager-config" "Rendered Kueue Configuration" "ConfigMap"
            mustGather = container "kueue-must-gather" "Support diagnostics collection" "Bash container"
            bundle = container "kueue-operator-bundle" "CSV, Kueue CRD, aggregated batch-admin/batch-user roles" "OLM bundle"
        }

        k8sApi = softwareSystem "Kubernetes API Server" "Cluster API, RBAC, admission" "External"
        olm = softwareSystem "OLM" "Operator Lifecycle Manager" "External"
        certManager = softwareSystem "cert-manager Operator" "Issues webhook and metrics certificates, injects CA (hard prerequisite)" "Internal Platform"
        monitoring = softwareSystem "OpenShift Monitoring" "prometheus-k8s scrapes operand metrics" "Internal Platform"
        rhodsOperator = softwareSystem "RHOAI rhods-operator" "Consumes Kueue as the queueing provider (inferred)" "Internal ODH"
        kuberay = softwareSystem "KubeRay" "RayJob / RayCluster" "Internal ODH"
        training = softwareSystem "Kubeflow Training Operator" "PyTorchJob, TFJob, MPIJob, XGBoostJob, PaddleJob" "Internal ODH"
        codeflare = softwareSystem "CodeFlare" "AppWrapper" "Internal ODH"
        jobset = softwareSystem "JobSet / LeaderWorkerSet" "Multi-pod workload APIs" "External"
        autoscaler = softwareSystem "Cluster Autoscaler" "ProvisioningRequest admission check" "External"

        admin -> kueueOperator "Creates Kueue/cluster" "HTTPS/6443 via kube-apiserver"
        user -> k8sApi "Creates jobs with kueue.x-k8s.io/queue-name" "HTTPS/6443"
        rhodsOperator -> kueueOperator "Creates/expects Kueue CR, labels namespaces"
        olm -> bundle "Installs (AllNamespaces, channel alpha)"

        operator -> k8sApi "Applies operand resources, updates Kueue.status" "HTTPS/6443, SA token"
        operator -> config "Renders"
        operator -> operand "Deploys (2 replicas)"
        operand -> config "Reads"
        operand -> k8sApi "Creates Workloads, suspends/unsuspends jobs" "HTTPS/6443, SA token"
        k8sApi -> operand "Admission webhooks" "HTTPS 443->9443, TLS"
        operator -> certManager "Creates Issuer/Certificates" "via API"
        certManager -> operand "Provides TLS certs, injects CA"
        monitoring -> operand "Scrapes /metrics" "HTTPS/8443, TLS + Bearer"

        operand -> kuberay "Queues RayJob/RayCluster" "CRD watch/patch"
        operand -> training "Queues training jobs" "CRD watch/patch"
        operand -> codeflare "Queues AppWrappers" "CRD watch/patch"
        operand -> jobset "Queues JobSet/LWS" "CRD watch/patch"
        operand -> autoscaler "ProvisioningRequest CRUD"
    }

    views {
        systemContext kueueOperator "SystemContext" {
            include *
            autoLayout
        }

        container kueueOperator "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
            element "Internal Platform" {
                background #f5a623
            }
            element "Person" {
                shape Person
            }
        }
    }
}
