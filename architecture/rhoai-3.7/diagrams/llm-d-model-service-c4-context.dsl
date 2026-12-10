workspace {
    model {
        modelOwner = person "Model Owner" "Creates ModelService CRs to serve a base model"
        platformTeam = person "Platform Team" "Publishes BaseConfig presets (ConfigMaps)"
        client = person "Inference Client" "Sends LLM inference requests"

        llmdModelService = softwareSystem "llm-d-model-service" "Kubernetes controller that reconciles ModelService (llm-d.ai/v1alpha1) into a disaggregated prefill/decode llm-d inference stack. Deprecated upstream." {
            manager = container "manager run" "controller-runtime manager. Health on :8081, metrics on :8443 HTTPS with authn/authz" "Go, Cobra CLI"
            reconciler = container "ModelServiceReconciler" "Interpolates templates, merges ModelService over BaseConfig, runs CreateOrUpdate on child resources, updates status" "Go controller"
            generate = container "manager generate" "Offline render of child resources from ModelService and BaseConfig files" "Go CLI subcommand"
            metricsSvc = container "Metrics Service" "modelservice-controller-manager-metrics-service, ClusterIP 8443/TCP" "Kubernetes Service"
        }

        k8sApi = softwareSystem "Kubernetes API Server" "Stores ModelService and child resources" "External"
        gateway = softwareSystem "Platform Gateway" "Gateway API implementation (Istio / kgateway) serving per-model HTTPRoutes" "External"
        epp = softwareSystem "Endpoint Picker (EPP)" "llm-d inference scheduler / Gateway API Inference Extension. Deployed per ModelService" "Internal RHOAI"
        vllm = softwareSystem "vLLM Prefill/Decode Pods" "Model servers deployed per ModelService" "Internal RHOAI"
        deployer = softwareSystem "llm-d deployer / stack" "Provides BaseConfig presets" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus" "Scrapes controller metrics" "External"
        huggingface = softwareSystem "HuggingFace Hub" "Model artifact source for hf:// URIs" "External"

        modelOwner -> k8sApi "Creates ModelService" "HTTPS/6443"
        platformTeam -> k8sApi "Creates BaseConfig ConfigMaps" "HTTPS/6443"
        deployer -> k8sApi "Installs BaseConfig presets" "HTTPS/6443"
        manager -> reconciler "Runs"
        reconciler -> k8sApi "Watches ModelService and child resources; GETs BaseConfig; CreateOrUpdate children; patches status" "HTTPS/6443, SA token"
        prometheus -> metricsSvc "Scrapes /metrics" "HTTPS/8443, Bearer token"
        metricsSvc -> manager "Forwards"
        llmdModelService -> epp "Creates EPP Deployment, Service, SA, RoleBinding, InferencePool, InferenceModel" "via Kubernetes API"
        llmdModelService -> vllm "Creates prefill/decode Deployments and Services" "via Kubernetes API"
        llmdModelService -> gateway "Creates HTTPRoute attached to Gateway parentRefs" "via Kubernetes API"
        client -> gateway "Inference requests" "HTTP(S)"
        gateway -> epp "Endpoint selection" "gRPC ext-proc"
        gateway -> vllm "Routes request to selected pod" "HTTP"
        vllm -> huggingface "Downloads model" "HTTPS/443, HF_TOKEN"
    }

    views {
        systemContext llmdModelService "SystemContext" {
            include *
            autoLayout
        }

        container llmdModelService "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Person" {
                shape person
            }
        }
    }
}
