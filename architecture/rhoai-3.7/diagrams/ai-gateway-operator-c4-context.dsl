workspace "ai-gateway-operator (RHOAI 3.7)" {
    model {
        admin = person "Platform Administrator" "Enables AI Gateway sub-components through the DataScienceCluster or AIGateway CR"

        aiGatewayOperator = softwareSystem "ai-gateway-operator" "Module operator that reconciles the AIGateway singleton and deploys AI Gateway sub-components from vendored kustomize manifests" {
            manager = container "Manager" "controller-runtime manager; health 8081/TCP, metrics 8443/TCP HTTPS" "Go (Cobra CLI)"
            reconciler = container "AIGateway Reconciler" "Action pipeline: render, deploy (SSA), GC, deployment/sub-module status" "Go Controller"
            tlsWatcher = container "TLS Profile Watcher" "Derives metrics TLS from OpenShift APIServer TLS profile; restarts on change" "Go"
            configLoader = container "Module Config Loader" "Defaults, ConfigMap mount, ODH_MODULE_OPERATOR_* env vars" "Go (Viper)"
            initContainer = container "copy-manifests" "Copies image-baked /manifests into writable emptyDir /opt/manifests" "Init container"
            manifests = container "Vendored Manifests" "batchgateway, maascontroller, aigatewaycontroller, aigrid kustomize trees" "Kustomize"
        }

        rhodsOperator = softwareSystem "rhods-operator" "Platform operator; deploys the module, creates AIGateway, aggregates status into the DSC" "Internal RHOAI"
        k8sApi = softwareSystem "Kubernetes API Server" "Cluster API (6443/TCP)" "External"
        openshiftConfig = softwareSystem "OpenShift APIServer config" "config.openshift.io TLS profile and adherence policy" "External"
        prometheus = softwareSystem "Prometheus" "Platform monitoring" "External"

        batchGateway = softwareSystem "llm-d Batch Gateway operator" "LLMBatchGateway operator (spec.batchGateway)" "Internal RHOAI"
        maas = softwareSystem "Models-as-a-Service (maas-controller)" "Multi-tenant MaaS controller with validating webhook (spec.modelsAsAService)" "Internal RHOAI"
        aiGatewayController = softwareSystem "ai-gateway-controller" "AIGuardrail controller; deployed together with MaaS" "Internal RHOAI"
        aiGrid = softwareSystem "Praxis AI Grid operator" "grid-operator in redhat-ai-grid (spec.aiGrid); internal LoadBalancers for SWIM/signals" "Internal RHOAI"
        gridPeers = softwareSystem "Remote AI Grid sites" "Peer sites on the cloud-internal network" "External"
        certManager = softwareSystem "cert-manager" "Issues MaaS certs on XKS only" "External"

        admin -> rhodsOperator "Enables aigateway in DataScienceCluster"
        admin -> aiGatewayOperator "Toggles AIGateway spec (Managed/Removed)" "kubectl via Kubernetes API"
        rhodsOperator -> aiGatewayOperator "Deploys overlays/rhoai, injects RELATED_IMAGE_*, creates AIGateway default-aigateway"
        rhodsOperator -> k8sApi "Creates AIGateway, reads status" "HTTPS/6443"
        aiGatewayOperator -> k8sApi "Watches, SSA apply, status, GC, TokenReview/SAR" "HTTPS/6443 TLS 1.2+"
        aiGatewayOperator -> openshiftConfig "Reads TLS profile" "HTTPS/6443"
        prometheus -> aiGatewayOperator "Scrapes /metrics" "HTTPS/8443 Bearer token"
        aiGatewayOperator -> batchGateway "Deploys and monitors readiness"
        aiGatewayOperator -> maas "Deploys, monitors Config/default, teardown handshake"
        aiGatewayOperator -> aiGatewayController "Deploys with MaaS"
        aiGatewayOperator -> aiGrid "Deploys CRDs and grid-operator"
        aiGrid -> gridPeers "SWIM gossip and signals" "7946/UDP, 9091/TCP"
        maas -> certManager "Certificates (XKS overlay only)"

        initContainer -> manifests "Copies to /opt/manifests"
        configLoader -> manager "Supplies configuration"
        manager -> reconciler "Runs"
        tlsWatcher -> manager "Configures metrics TLS / triggers restart"
        reconciler -> manifests "Rewrites params.env and renders"
        reconciler -> k8sApi "SSA apply and status" "HTTPS/6443"
        tlsWatcher -> openshiftConfig "Get + watch" "HTTPS/6443"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443"
    }

    views {
        systemContext aiGatewayOperator "SystemContext" {
            include *
            autoLayout
        }

        container aiGatewayOperator "Containers" {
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
                background #6aa8ef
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
