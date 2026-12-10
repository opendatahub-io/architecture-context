workspace "KServe (RHOAI 3.7)" "C4 context for KServe, generated from architecture/rhoai-3.7/kserve.md" {

    model {
        dataScientist = person "Data Scientist" "Deploys InferenceServices, LLMInferenceServices and InferenceGraphs"
        inferenceClient = person "Inference Client" "Calls model endpoints through the platform Gateway"

        kserve = softwareSystem "KServe" "RHOAI model serving control plane: reconciles ISVC, LLMISVC, InferenceGraph, ServingRuntime and cache CRDs" {
            kserveModule = container "kserve-module" "Module operator; reconciles the Kserve CR and installs the serving stack from embedded manifests via SSA" "Go controller-runtime"
            controller = container "kserve-controller-manager" "Reconciles InferenceService, InferenceGraph, TrainedModel, ServingRuntime; secure metrics 8443/TCP" "Go controller-runtime"
            webhook = container "kserve webhook server" "ISVC defaulter/validators and pod mutator (storage-initializer, agent injection); 9443/TCP" "Go admission webhook"
            llmController = container "llmisvc-controller-manager" "Reconciles LLMInferenceService(Config); orchestrates llm-d; hosts /convert and LLMISVC webhooks" "Go controller-runtime"
            localModelController = container "kserve-localmodel-controller-manager" "Model cache and KernelCache controllers; PV/PVC and download Jobs" "Go controller-runtime"
            localModelAgent = container "kserve-localmodelnode-agent" "Per-node model download agent" "Go DaemonSet"
            router = container "InferenceGraph router" "Executes graph steps; 8080/TCP; Bearer + TokenReview/SAR" "Go HTTP service"
            agent = container "kserve-agent" "Sidecar for payload logging, batching, model pulling; 9081/TCP" "Go sidecar"
            storageInitializer = container "storage-initializer" "Init container that downloads model artifacts" "Python 3.12"
            modelServer = container "Model server runtime" "autogluon-server built here; vLLM/RHAIIS, OVMS, MLServer via ClusterServingRuntime; 8080/TCP REST, gRPC OIP v2" "Python / external images"
        }

        rhoaiOperator = softwareSystem "RHOAI Operator" "Creates the Kserve module CR and consumes status" "Internal RHOAI"
        odhModelController = softwareSystem "odh-model-controller" "OpenShift serving integration: Routes, auth, NIM, runtime templates" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "UI for model deployment" "Internal RHOAI"
        gateway = softwareSystem "Platform Gateway" "data-science-gateway (Gateway API, OSSM/Envoy); TLS termination and auth" "Internal RHOAI"
        llmd = softwareSystem "llm-d" "EPP scheduler, routing sidecar, InferencePool; vLLM workloads" "Internal RHOAI"
        kuadrant = softwareSystem "Red Hat Connectivity Link (Kuadrant)" "AuthPolicy and TelemetryPolicy for OCSF audit" "External"
        k8s = softwareSystem "Kubernetes / OpenShift API" "kube-apiserver 6443/TCP; APIServer TLS profile" "External"
        lws = softwareSystem "LeaderWorkerSet operator" "Multi-node LLM workloads" "External"
        keda = softwareSystem "KEDA" "Custom Metrics Autoscaler" "External"
        istio = softwareSystem "Istio / Knative" "DestinationRule; legacy serverless VirtualService / Knative Service" "External"
        monitoring = softwareSystem "OpenShift Monitoring / Perses" "Prometheus scrape, ServiceMonitor, PodMonitor, dashboards" "External"
        certManager = softwareSystem "cert-manager" "TLS for llm-d components and xKS variant" "External"
        storage = softwareSystem "Model Storage" "S3, GCS, Azure, Hugging Face, ModelScope, OCI, HDFS, Git" "External"
        loggerSink = softwareSystem "Payload Logger Sink" "CloudEvents receiver" "External"

        dataScientist -> dashboard "Deploys models"
        dataScientist -> k8s "Creates ISVC / LLMISVC / InferenceGraph" "HTTPS/6443"
        dashboard -> k8s "Creates serving CRs" "HTTPS/6443"
        inferenceClient -> gateway "Inference requests" "HTTPS/443"
        inferenceClient -> router "InferenceGraph requests via Route" "HTTPS/443 → 8080"

        rhoaiOperator -> kserveModule "Creates Kserve default-kserve CR" "HTTPS/6443"
        kserveModule -> k8s "SSA of CRDs, RBAC, webhooks, SCCs, runtimes, presets" "HTTPS/6443"
        kserveModule -> odhModelController "Renders and installs"
        kserveModule -> controller "Installs and upgrades"
        kserveModule -> llmController "Installs and upgrades"
        kserveModule -> localModelController "Installs (optional model cache)"
        kserveModule -> kuadrant "Manages TelemetryPolicy (RHCL >= 1.5.1)"
        kserveModule -> monitoring "ServiceMonitors, PersesDashboards"
        kserveModule -> certManager "Certificates / Issuers"

        k8s -> webhook "Admission requests" "HTTPS/443 → 9443"
        controller -> k8s "Reconciles workloads, HTTPRoutes, HPA/KEDA" "HTTPS/6443"
        controller -> keda "Creates ScaledObjects"
        controller -> istio "Legacy serverless resources"
        llmController -> k8s "Deployments/LWS, InferencePool, HTTPRoute, NetworkPolicy" "HTTPS/6443"
        llmController -> llmd "Orchestrates"
        llmController -> lws "Creates LeaderWorkerSets"
        llmController -> gateway "Attaches HTTPRoutes"
        localModelController -> localModelAgent "Coordinates node downloads"
        localModelAgent -> storage "Downloads models" "HTTPS/443"
        webhook -> storageInitializer "Injects into model pods"
        webhook -> agent "Injects into model pods"
        storageInitializer -> storage "Downloads model artifacts" "HTTPS/443"
        agent -> loggerSink "Payload logging" "CloudEvents HTTP/HTTPS"
        gateway -> modelServer "Routes inference" "HTTP/h2c 8080"
        gateway -> llmd "ext-proc and vLLM traffic" "gRPC / HTTPS 8000-8443"
        router -> k8s "TokenReview + SubjectAccessReview" "HTTPS/6443"
        router -> modelServer "Graph step calls" "HTTP/HTTPS"
        monitoring -> controller "Scrapes metrics" "HTTPS/8443"
        odhModelController -> gateway "Configures auth and routes"
    }

    views {
        systemContext kserve "SystemContext" {
            include *
            autoLayout
        }

        container kserve "Containers" {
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
                background #6ba5e7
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
        }
    }
}
