workspace "trainer (RHOAI 3.7)" "Generated from architecture/rhoai-3.7/trainer.md" {
    model {
        user = person "Data Scientist / ML Engineer" "Submits TrainJobs via SDK, Dashboard or kubectl (training-edit RBAC)"

        trainer = softwareSystem "Trainer (Kubeflow Trainer v2, RHOAI)" "Runs distributed AI/ML training as TrainJobs backed by JobSet, plus the module operator that installs the stack" {
            trainerOperator = container "trainer-operator" "Reconciles the singleton Trainer CR; checks the JobSet dependency; renders baked manifests and SSA-applies operand, runtimes and imagestreams; label-based GC" "Go, controller-runtime, odh-platform-utilities"
            controllerManager = container "kubeflow-trainer-controller-manager" "Reconciles TrainJob, TrainingRuntime, ClusterTrainingRuntime and OptimizationJob; builds JobSets and PodGroups; RHAI progression tracking and per-job NetworkPolicy" "Go, controller-runtime"
            webhooks = container "Admission webhooks" "Mutates and validates TrainJobs, runtimes and OptimizationJobs on :9443 (failurePolicy Fail)" "In-process HTTPS server"
            statusServer = container "Status server" "Receives runtime status from training pods on :10443; projected SA JWT auth; TrainJobStatus gate off by default" "In-process HTTPS server"
            runtimes = container "ClusterTrainingRuntimes" "torch-distributed CPU/CUDA/ROCm, training-hub, OpenMPI, speculator, vLLM extract" "Kubernetes manifests"
        }

        rhods = softwareSystem "rhods-operator" "Platform operator; creates the Trainer CR and odh-trainer-config ConfigMap" "Internal RHOAI"
        dashboard = softwareSystem "RHOAI Dashboard / Kubeflow SDK" "Clients that create TrainJobs" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API Server" "Control plane, admission, OIDC issuer" "External"
        jobset = softwareSystem "JobSet / JobSet Operator" "Execution substrate for every TrainJob (required)" "Internal RHOAI"
        schedulers = softwareSystem "CoScheduling / Volcano" "Optional gang scheduling via PodGroups" "External"
        kueue = softwareSystem "Kueue" "Quota admission of TrainJobs (indirect)" "Internal RHOAI"
        katib = softwareSystem "Katib suggestion service" "Per-OptimizationJob HPO algorithm Deployment (alpha)" "External"
        trainingPods = softwareSystem "Training pods" "PyTorch, MPI, JAX, XGBoost, Flux, training-hub workloads in user namespaces" "External"
        monitoring = softwareSystem "OpenShift Monitoring" "Prometheus, ServiceMonitor, PrometheusRules" "External"
        olm = softwareSystem "OLM" "OperatorConditions / ClusterExtensions for JobSet operator detection" "External"
        openshiftConfig = softwareSystem "OpenShift APIServer config" "Cluster TLS security profile" "External"

        user -> dashboard "Uses"
        user -> k8s "Creates TrainJobs" "HTTPS/6443"
        dashboard -> k8s "Creates TrainJobs" "HTTPS/6443"
        rhods -> k8s "Creates Trainer CR, odh-trainer-config" "HTTPS/6443"

        trainerOperator -> k8s "Watches Trainer; SSA apply; GC" "HTTPS/6443"
        trainerOperator -> controllerManager "Deploys and configures (TLS profile, images)"
        trainerOperator -> runtimes "Applies"
        trainerOperator -> jobset "Checks JobSetOperator health / JobSet CRD" "HTTPS/6443"
        trainerOperator -> olm "Lists OperatorConditions / ClusterExtensions" "HTTPS/6443"
        trainerOperator -> openshiftConfig "Reads TLS profile" "HTTPS/6443"

        k8s -> webhooks "AdmissionReview" "HTTPS/443->9443"
        controllerManager -> k8s "Reconciles; creates JobSets, PodGroups, Secrets, NetworkPolicies" "HTTPS/6443"
        controllerManager -> jobset "Creates JobSets" "HTTPS/6443"
        controllerManager -> schedulers "Creates PodGroups" "HTTPS/6443"
        controllerManager -> trainingPods "Polls /metrics (progression)" "HTTP/28080 plaintext"
        controllerManager -> katib "GetSuggestions" "gRPC plaintext"
        controllerManager -> openshiftConfig "Reads TLS profile" "HTTPS/6443"
        trainingPods -> statusServer "POST runtime status (gated)" "HTTPS/10443"
        kueue -> k8s "Admits / suspends TrainJobs" "HTTPS/6443"
        monitoring -> controllerManager "Scrapes /metrics" "HTTPS/8443"
        monitoring -> trainerOperator "Scrapes /metrics" "HTTPS/8443"
    }

    views {
        systemContext trainer "SystemContext" {
            include *
            autoLayout
        }

        container trainer "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape person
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
