workspace "TrustyAI Service Operator (RHOAI 3.7)" {
    model {
        user = person "Data Scientist / ML Engineer" "Creates TrustyAIService, LMEvalJob, EvalHub and NemoGuardrails CRs and calls their APIs"
        platformAdmin = person "Platform Administrator" "Enables TrustyAI via DataScienceCluster"

        trustyai = softwareSystem "TrustyAI Service Operator" "Deploys and manages TrustyAI workloads: explainability service, LM-Eval jobs, EvalHub and NeMo Guardrails" {
            module = container "trustyai-operator-module" "Reconciles cluster-scoped TrustyAI component CR and installs the operator from bundled manifests" "Go Operator (odh-platform-utilities)"
            manager = container "Operator Manager" "Single controller-runtime v0.25.1 manager; metrics 8443 (TokenReview+SAR), health 8081" "Go Operator"
            tasController = container "TAS Controller" "Reconciles TrustyAIService; patches KServe InferenceServices for payload logging" "Go Controller"
            lmesController = container "LMES Controller" "Reconciles LMEvalJob into evaluation pods; reads progress via pods/exec" "Go Controller"
            evalhubController = container "EvalHub Controller" "Reconciles EvalHub and tenant RBAC; reports job failures" "Go Controller"
            nemoController = container "NeMo Guardrails Controller" "Reconciles NemoGuardrails servers" "Go Controller"
            webhook = container "Conversion Webhook" "/convert on 9443 for EvalHub and TrustyAIService v1alpha1<->v1" "Go Webhook"
            tasService = container "TrustyAI Service" "Fairness, drift and explainability metrics; kube-rbac-proxy 8443, internal-tls-proxy 4443" "Quarkus + kube-rbac-proxy"
            lmPod = container "LMEvalJob Pod" "lm-evaluation-harness supervised by lmes-driver (127.0.0.1)" "Python + Go driver"
            evalhub = container "EvalHub" "Evaluation orchestration API with SQLite/PostgreSQL, optional MCP; kube-rbac-proxy 8443" "Go service + kube-rbac-proxy"
            nemo = container "NeMo Guardrails Server" "LLM guardrails server; optional kube-rbac-proxy 8443/8444" "NeMo Guardrails"
        }

        odhOperator = softwareSystem "opendatahub-operator / DSC" "Platform operator driving component lifecycle" "Internal ODH"
        kserve = softwareSystem "KServe" "Model serving (InferenceService, ModelMesh)" "Internal ODH"
        dashboard = softwareSystem "ODH Dashboard" "RHOAI web UI" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Experiment tracking" "Internal ODH"
        kueue = softwareSystem "Kueue" "Job queueing" "Internal ODH"
        kuadrant = softwareSystem "Kuadrant MCP Gateway" "MCP exposure" "Internal ODH"
        k8s = softwareSystem "Kubernetes / OpenShift API" "API server, Routes, service-ca, APIServer TLS profile" "External"
        router = softwareSystem "OpenShift Router" "External HTTPS ingress via Routes" "External"
        prometheus = softwareSystem "Prometheus / User Workload Monitoring" "Metrics scraping via ServiceMonitors" "External"
        istio = softwareSystem "Istio" "DestinationRule/VirtualService for TAS with Raw KServe" "External"
        database = softwareSystem "PostgreSQL / MySQL" "TAS and EvalHub storage" "External"
        llm = softwareSystem "Model / LLM Endpoints" "Inference endpoints evaluated or guarded" "External"
        otel = softwareSystem "OTel Collector" "Telemetry export (optional)" "External"

        platformAdmin -> odhOperator "Enables TrustyAI component"
        odhOperator -> module "Creates TrustyAI component CR" "HTTPS/6443"
        module -> k8s "Applies CRDs, RBAC, operator Deployment" "HTTPS/6443"
        module -> manager "Deploys"
        manager -> tasController "Hosts"
        manager -> lmesController "Hosts"
        manager -> evalhubController "Hosts"
        manager -> nemoController "Hosts"
        manager -> webhook "Hosts"
        manager -> k8s "Reconciles resources, TokenReview/SAR, reads TLS profile" "HTTPS/6443"
        manager -> otel "Exports telemetry" "OTLP 4317/4318"
        k8s -> webhook "CRD conversion" "HTTPS 443->9443"

        user -> k8s "Creates CRs" "HTTPS/6443"
        user -> router "Calls TAS, EvalHub, NeMo APIs" "HTTPS/443 Bearer"
        dashboard -> router "UI access to TAS/EvalHub" "HTTPS/443"
        router -> tasService "Re-encrypt" "HTTPS/8443"
        router -> evalhub "Re-encrypt" "HTTPS/8443"
        router -> nemo "Re-encrypt (auth) or edge (no auth)" "HTTPS/8443 or HTTP/8000"

        tasController -> tasService "Deploys"
        tasController -> kserve "Patches InferenceService payload logger" "HTTPS/6443"
        tasController -> istio "Creates DR/VS (optional)"
        kserve -> tasService "Sends inference payloads" "HTTPS 443->4443 / HTTP 80->8080"
        tasService -> database "Stores metrics data" "JDBC TLS verify-ca"

        lmesController -> lmPod "Creates; pods/exec status" "HTTPS/6443"
        lmPod -> llm "Runs evaluations" "HTTPS/443"

        evalhubController -> evalhub "Deploys; reports job failures" "HTTPS/8443"
        evalhub -> k8s "Creates Jobs in tenant namespaces" "HTTPS/6443"
        evalhub -> mlflow "Tracks experiments" "HTTPS/443"
        evalhub -> database "Stores evaluations" "pgx/5432"
        evalhubController -> kueue "Workload queueing"
        evalhubController -> kuadrant "MCP gateway extension"

        nemoController -> nemo "Deploys"
        nemo -> llm "Guarded LLM calls" "HTTPS/443"

        prometheus -> manager "Scrapes metrics" "HTTPS/8443"
        prometheus -> tasService "Scrapes /q/metrics" "HTTP/8080"
        prometheus -> evalhub "Scrapes metrics" "HTTP/8081"
    }

    views {
        systemContext trustyai "SystemContext" {
            include *
            autoLayout
        }

        container trustyai "Containers" {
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
                background #4a90e2
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
