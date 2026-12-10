workspace "training-operator" "Kubeflow Training Operator v1 in RHOAI 3.7" {
    model {
        user = person "Data Scientist" "Submits distributed training jobs from workbenches via the Kubeflow Training SDK, CodeFlare SDK or oc"

        trainingOperator = softwareSystem "training-operator" "Kubeflow Training Operator v1 (KFTO): reconciles PyTorchJob, TFJob, XGBoostJob, PaddleJob, JAXJob and MPIJob into pods, headless services and supporting resources" {
            manager = container "Manager" "controller-runtime Manager; single /manager binary from cmd/training-operator.v1" "Go"
            reconcilers = container "Job Reconcilers" "One reconciler per scheme: PyTorch (elastic HPA, DNS-wait init, NetworkPolicy), TF, XGBoost, Paddle, JAX, MPI (launcher RBAC, hostfile)" "Go, controller-runtime"
            webhook = container "Validating Webhook Server" "Validates CREATE/UPDATE for JAX, Paddle, PyTorch, TF, XGBoost jobs; no MPIJob webhook" "Go, HTTPS :9443"
            certRotator = container "Cert Rotator" "Generates self-signed CA and serving cert, injects caBundle" "OPA cert-controller"
            metrics = container "Metrics Server" "Prometheus metrics; plain HTTP, no authn/authz" "HTTP :8080"
            health = container "Health Probes" "/healthz, /readyz gated on cert and webhook readiness" "HTTP :8081"

            manager -> reconcilers "Starts after certs ready"
            manager -> webhook "Starts after certs ready"
            manager -> certRotator "Runs"
            manager -> metrics "Serves"
            manager -> health "Serves"
        }

        kubeApi = softwareSystem "Kubernetes API Server" "Stores job CRs and child resources; calls admission webhooks" "External"
        ocpConfig = softwareSystem "OpenShift APIServer Config" "config.openshift.io/v1 APIServer cluster - TLS security profile" "External"
        registries = softwareSystem "Container Registries" "User training images, operator image, ghcr.io kubectl-delivery:latest" "External"
        gangScheduler = softwareSystem "Volcano / scheduler-plugins" "Optional gang scheduling via PodGroups (not enabled in RHOAI manifests)" "External"

        platformOperator = softwareSystem "rhods-operator / opendatahub-operator" "Deploys manifests/rhoai as DataScienceCluster trainingoperator component" "Internal RHOAI"
        monitoring = softwareSystem "OpenShift Monitoring" "Prometheus scraping via PodMonitor" "Internal RHOAI"
        kueue = softwareSystem "Kueue" "Queues and admits kubeflow.org jobs via suspend/resume" "Internal RHOAI"
        sdk = softwareSystem "Kubeflow Training SDK / Workbenches / CodeFlare SDK" "Creates job CRs from notebooks" "Internal RHOAI"
        trainingPods = softwareSystem "Training Job Pods" "Master/Worker/PS/Chief/Launcher pods and headless services in user namespaces" "Workload"

        user -> sdk "Uses"
        sdk -> kubeApi "Creates job CRs" "HTTPS/6443, OAuth bearer token"
        kubeApi -> webhook "AdmissionReview" "HTTPS 443->9443, TLS per cluster profile"
        reconcilers -> kubeApi "Watches CRs; creates Pods, Services, NetworkPolicies, HPAs, RBAC, ConfigMaps, PodGroups; updates status" "HTTPS/6443, SA token"
        certRotator -> kubeApi "Writes webhook cert Secret; patches VWC caBundle" "HTTPS/6443"
        manager -> ocpConfig "Reads tlsSecurityProfile at startup" "HTTPS/6443"
        kubeApi -> trainingPods "Schedules"
        trainingPods -> registries "Images pulled by kubelet" "HTTPS/443"
        reconcilers -> gangScheduler "Creates PodGroups (optional)" "HTTPS/6443"
        platformOperator -> trainingOperator "Deploys and manages"
        monitoring -> metrics "Scrapes /metrics" "HTTP/8080, no auth"
        kueue -> kubeApi "Suspends/resumes job CRs"
    }

    views {
        systemContext trainingOperator "SystemContext" {
            include *
            autoLayout
        }

        container trainingOperator "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape person
                background #08427b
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
            element "Workload" {
                background #f5a623
                color #000000
            }
        }
    }
}
