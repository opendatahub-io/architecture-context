workspace "trainer-operator (RHOAI 3.7)" "Trainer v2 module operator for the ODH/RHOAI modular platform" {
    model {
        dataScientist = person "Data Scientist" "Submits TrainJobs that reference ClusterTrainingRuntimes"
        platformAdmin = person "Platform Admin" "Enables the Trainer component through the platform operator"

        trainerOperator = softwareSystem "trainer-operator" "Reconciles the singleton Trainer CR and deploys the Kubeflow Trainer v2 control plane, ClusterTrainingRuntimes and ImageStreams from embedded manifests" {
            manager = container "trainer-operator manager" "controller-runtime operator. Reconciles Trainer/default-trainer. Metrics on 8443/TCP HTTPS, probes on 8081/TCP" "Go 1.26" {
                reconciler = component "Trainer reconciler" "Action chain: dependency check, namespace, releases, render, SSA deploy, deployment health, strip finalizers, GC" "odh-platform-utilities framework"
                depChecker = component "Dependency checker" "Checks the JobSet Operator (OLM), the JobSetOperator/cluster CR health and the JobSet CRD" "Go"
                manifestPipeline = component "Manifest/params pipeline" "Copies embedded templates, applies RELATED_IMAGE_* to params.env, renders kustomize (rhoai overlay), injects operand TLS" "Go + kustomize"
                tlsPackage = component "TLS profile package" "Loads the APIServer TLS profile and adherence policy, configures metrics TLS, translates the profile for the operand, restarts on change" "Go crypto/tls"
            }
            operand = container "kubeflow-trainer-controller-manager" "Kubeflow Trainer 2.3.0 operand. Reconciles TrainJobs into JobSets. Webhooks 9443, metrics 8443, status 10443" "Go (upstream Kubeflow Trainer)"
            runtimes = container "ClusterTrainingRuntimes" "16 platform training blueprints: torch-distributed, training-hub, openmpi, speculator, vllm-extract" "trainer.kubeflow.org CRs"
            imageStreams = container "ImageStreams" "training-hub-universal-cuda/rocm/cpu (OpenShift only)" "image.openshift.io"
        }

        rhodsOperator = softwareSystem "rhods-operator" "Platform operator. Creates the Trainer CR, injects env, owns odh-trainer-config" "Internal ODH"
        k8sApi = softwareSystem "Kubernetes API server" "Cluster control plane" "External"
        jobSetOperator = softwareSystem "OpenShift JobSet Operator" "Provides JobSet (jobset.x-k8s.io/v1alpha2). Hard dependency" "External"
        olm = softwareSystem "OLM" "Operator Lifecycle Manager, used to detect the JobSet Operator" "External"
        openshiftConfig = softwareSystem "OpenShift config API" "apiservers.config.openshift.io (TLS profile), clusterversions" "External"
        prometheus = softwareSystem "Prometheus / OpenShift monitoring" "Scrapes operator and operand metrics" "External"
        volcano = softwareSystem "Volcano / scheduler-plugins" "Optional gang scheduling (podgroups)" "External"
        trainingImages = softwareSystem "Training images" "odh-th-torch-*, speculator, vllm container images" "Internal ODH"

        platformAdmin -> rhodsOperator "Enables Trainer component"
        rhodsOperator -> trainerOperator "Creates Trainer/default-trainer, injects APPLICATIONS_NAMESPACE and RELATED_IMAGE_*" "HTTPS/6443 via API server"
        dataScientist -> operand "Creates TrainJobs (via API server, admitted by webhooks)" "HTTPS/6443"

        trainerOperator -> k8sApi "Watch, SSA apply, GC, TokenReview/SAR" "HTTPS/6443, TLS 1.2+, SA token"
        trainerOperator -> jobSetOperator "Checks JobSetOperator/cluster health and JobSet CRD" "HTTPS/6443"
        trainerOperator -> olm "Lists operatorconditions / clusterextensions" "HTTPS/6443"
        trainerOperator -> openshiftConfig "Reads TLS profile and adherence policy" "HTTPS/6443"
        prometheus -> trainerOperator "Scrapes /metrics" "HTTPS/8443, Bearer token"
        operand -> jobSetOperator "Creates JobSets for TrainJobs" "HTTPS/6443"
        operand -> volcano "Creates podgroups (optional)" "HTTPS/6443"
        runtimes -> trainingImages "References container images"
        imageStreams -> trainingImages "Tags container images"

        reconciler -> depChecker "Runs dependency checks"
        reconciler -> manifestPipeline "Renders manifests"
        tlsPackage -> manifestPipeline "Provides operand tls: config"
        reconciler -> k8sApi "SSA apply rendered resources" "HTTPS/6443"
        depChecker -> jobSetOperator "Health check" "HTTPS/6443"
        depChecker -> olm "Install detection" "HTTPS/6443"
        tlsPackage -> openshiftConfig "Get/watch APIServer TLS profile" "HTTPS/6443"

        manager -> operand "Deploys via SSA, watches availability, rolls out on TLS config hash change" "HTTPS/6443 via API server"
        manager -> runtimes "Deploys; deletes by label on finalize" "HTTPS/6443 via API server"
        manager -> imageStreams "Deploys (OpenShift only)" "HTTPS/6443 via API server"
        manager -> k8sApi "Reconciliation and metrics authn/authz" "HTTPS/6443"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443, Bearer token"
        prometheus -> operand "Scrapes /metrics" "HTTPS/8443, Bearer token"
        k8sApi -> operand "Admission webhooks (failurePolicy Fail)" "HTTPS/443 to 9443"
    }

    views {
        systemContext trainerOperator "SystemContext" {
            include *
            autoLayout
        }

        container trainerOperator "Containers" {
            include *
            autoLayout
        }

        component manager "Components" {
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
            element "Component" {
                background #85bbf0
                color #000000
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal ODH" {
                background #7ed321
                color #000000
            }
        }
    }
}
