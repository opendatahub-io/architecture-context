workspace "llm-d-batch-gateway-operator" "RHOAI 3.7 - C4 context for the llm-d Batch Gateway operator" {
    model {
        user = person "Platform / Namespace Admin" "Creates LLMBatchGateway CRs"
        client = person "Batch API Client" "Submits OpenAI-compatible batch jobs and files"

        operator = softwareSystem "llm-d-batch-gateway-operator" "Reconciles LLMBatchGateway CRs into a Batch Gateway stack by rendering embedded Helm charts and applying them with SSA" {
            manager = container "manager" "Entrypoint; starts controllers, probes, TLS watcher; metrics 8443/TCP, probes 8081/TCP" "Go, controller-runtime v0.23.3"
            reconciler = container "LLMBatchGatewayReconciler" "Validates spec, renders charts, SSA, orphan sweep, status" "Go reconciler"
            helmRenderer = container "HelmRenderer" "Maps CR spec to Helm values; renders batch-gateway and llm-d-async charts in memory" "helm.sh/helm/v3 v3.20.2"
            secretSync = container "Secret sync" "ReferenceGrant-gated cross-namespace credential copy" "Go"
            metricsController = container "MetricsController" "Keeps operator metrics Service, ServiceMonitor, PrometheusRule in sync" "Go reconciler"
            tlsWatcher = container "TLS profile watcher" "Reads OpenShift APIServer TLS profile; restarts on change" "openshift/controller-runtime-common"
        }

        batchGateway = softwareSystem "Batch Gateway operands" "apiserver (8000/TCP), processor, gc, async-processor deployed per LLMBatchGateway" "Internal RHOAI"

        odhOperator = softwareSystem "opendatahub-operator (rhods-operator)" "Platform orchestrator; supplies operand images via params.env" "Internal RHOAI"
        aiGatewayOperator = softwareSystem "ai-gateway-operator" "Parent module operator; deploys this operator's config/base" "Internal RHOAI"
        platformGateway = softwareSystem "Platform Gateway / auth proxy" "Gateway API implementation (e.g. MaaS); injects tenant header and proxy token" "Internal RHOAI"
        inferenceGateway = softwareSystem "llm-d inference gateway / InferencePool" "Model serving targets for dispatched requests" "Internal RHOAI"
        serviceCA = softwareSystem "OpenShift service-ca" "Issues operator metrics serving cert" "Internal RHOAI"
        monitoring = softwareSystem "OpenShift monitoring / Thanos Querier" "Scrapes metrics; async dispatch gating queries" "Internal RHOAI"

        k8s = softwareSystem "Kubernetes API" "Cluster API server" "External"
        certManager = softwareSystem "cert-manager" "Optional API server TLS cert" "External"
        promOperator = softwareSystem "Prometheus Operator" "ServiceMonitor / PodMonitor / PrometheusRule" "External"
        postgres = softwareSystem "PostgreSQL" "Job state and optional SQL queues" "External"
        redis = softwareSystem "Redis / Valkey" "Default redis-sortedset async transport" "External"
        objectStore = softwareSystem "S3 / GCS / PVC" "Batch input and output files" "External"

        user -> k8s "Creates LLMBatchGateway" "HTTPS/6443"
        odhOperator -> aiGatewayOperator "Configures via DSC aigateway.batchGateway"
        aiGatewayOperator -> operator "Deploys (kustomize config/base)"
        operator -> k8s "Watches, server-side applies, orphan cleanup, status" "HTTPS/6443 SA token"
        operator -> batchGateway "Creates and owns" "SSA via Kubernetes API"
        operator -> certManager "Creates Certificate (optional)"
        operator -> promOperator "Creates monitors / rules (optional)"
        operator -> platformGateway "Creates HTTPRoute attached via parentRefs; watches ReferenceGrants"
        serviceCA -> operator "Issues metrics TLS cert"
        monitoring -> operator "Scrapes /metrics" "HTTPS/8443 Bearer"

        manager -> reconciler "Starts"
        manager -> metricsController "Starts"
        manager -> tlsWatcher "Starts"
        reconciler -> helmRenderer "Renders charts"
        reconciler -> secretSync "Copies cross-namespace secretRef"
        tlsWatcher -> helmRenderer "Injects TLS values"
        reconciler -> k8s "SSA operands" "HTTPS/6443"
        secretSync -> k8s "ReferenceGrant check, Secret copy" "HTTPS/6443"
        metricsController -> k8s "Service, ServiceMonitor, PrometheusRule" "HTTPS/6443"
        tlsWatcher -> k8s "Reads APIServer TLS profile" "HTTPS/6443"

        client -> platformGateway "Batch API calls" "HTTPS/443"
        platformGateway -> batchGateway "Forwards /v1/batches, /v1/files" "HTTP(S)/8000 X-Gateway-Token"
        batchGateway -> postgres "Job state" "PostgreSQL/5432"
        batchGateway -> redis "Async queues" "RESP/6379"
        batchGateway -> objectStore "Files" "HTTPS/443"
        batchGateway -> inferenceGateway "Dispatches inference requests" "HTTP(S)"
        batchGateway -> monitoring "Dispatch gating queries (optional)" "HTTPS/9091"
    }

    views {
        systemContext operator "SystemContext" {
            include *
            autoLayout
        }

        container operator "Containers" {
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
                background #6aa9f0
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
