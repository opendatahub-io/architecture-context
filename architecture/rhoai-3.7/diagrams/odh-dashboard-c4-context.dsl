workspace "ODH Dashboard (RHOAI 3.7)" {
    model {
        user = person "Data Scientist / Admin" "Uses the RHOAI web console to manage projects, workbenches, models and AI assets"

        dashboard = softwareSystem "ODH Dashboard" "Red Hat OpenShift AI web console with Go dashboard-operator and federated feature modules" {
            operator = container "dashboard-operator" "Reconciles the singleton Dashboard CR, renders kustomize overlays and applies them via SSA, manages legacy redirects" "Go / controller-runtime v0.24.1"
            webhook = container "Validating Webhook" "Dashboard singleton and namespaced-RBAC consent protection (disabled by default)" "Go, 9443/TCP"
            kubeRbacProxy = container "kube-rbac-proxy" "TLS termination and TokenReview/SAR (list projects) authentication" "Go sidecar, 8443/TCP"
            backend = container "odh-dashboard" "React 18 / PatternFly 6 SPA served by Fastify 5 backend; proxies K8s, Prometheus and module APIs with the user token" "TypeScript / Node.js 22, 127.0.0.1:8080"
            coreBff = container "core-bff" "Cross-cutting APIs, K8s/WebSocket proxy, MaaS Portal bundle" "Go sidecar, 8943/TCP"
            moduleBffs = container "Module BFFs" "model-registry, gen-ai, maas, mlflow, eval-hub, automl, autorag, agent-ops, notebooks, data-registry, data-connect-hub" "Go + Module Federation UI, 8043-9243/TCP"
            redirect = container "dashboard-redirect" "301 redirect from legacy Routes to Gateway hostname" "nginx 1.26, 8080/TCP"
        }

        rhodsOperator = softwareSystem "rhods-operator" "Platform operator; installs dashboard-operator and creates Dashboard CR" "Internal ODH"
        gateway = softwareSystem "data-science-gateway" "Platform Gateway API gateway in openshift-ingress" "Internal ODH"
        router = softwareSystem "OpenShift Router" "Serves legacy Routes with edge TLS" "External"
        k8sApi = softwareSystem "Kubernetes API Server" "Resource CRUD and policy decision point (user RBAC)" "External"
        monitoring = softwareSystem "OpenShift Monitoring" "Thanos Querier / Prometheus, Perses" "External"
        serviceCa = softwareSystem "service-ca / cert-manager" "Serving certificates" "External"
        modelRegistry = softwareSystem "Model Registry" "Model metadata store" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Experiment tracking" "Internal ODH"
        trusty = softwareSystem "TrustyAI / EvalHub" "Model evaluation" "Internal ODH"
        dsp = softwareSystem "Data Science Pipelines" "Pipelines, AutoML, AutoRAG backend" "Internal ODH"
        feast = softwareSystem "Feast registry" "Feature store metadata (TLS not verified by client)" "Internal ODH"
        kserve = softwareSystem "KServe" "InferenceService / ServingRuntime" "Internal ODH"
        genAi = softwareSystem "Llama Stack / MaaS / NeMo / MCP" "Gen AI backends" "Internal ODH"
        storage = softwareSystem "S3 / Milvus / pgvector" "Object and vector storage" "External"

        user -> gateway "Opens dashboard" "HTTPS/443"
        user -> router "Legacy bookmarks" "HTTPS/443 edge TLS"
        gateway -> kubeRbacProxy "Routes via HTTPRoute" "HTTPS/8443 re-encrypt"
        router -> redirect "Forwards" "HTTP/8080"
        kubeRbacProxy -> k8sApi "TokenReview + SAR" "HTTPS/6443"
        kubeRbacProxy -> backend "Forwards with x-forwarded-access-token" "HTTP loopback 8080"
        backend -> k8sApi "Proxies K8s calls with user token" "HTTPS/6443"
        backend -> moduleBffs "Module Federation assets + APIs" "HTTPS/8043-9243"
        backend -> monitoring "Metrics queries" "HTTPS/9092"
        backend -> feast "Feature store browsing" "HTTPS/6572-6573 (unverified TLS)"
        backend -> dsp "Pipelines" "HTTPS/8443"
        coreBff -> k8sApi "Core APIs, K8s/WS proxy" "HTTPS/6443"
        moduleBffs -> k8sApi "Resource access, SSAR" "HTTPS/6443"
        moduleBffs -> modelRegistry "model-registry module" "HTTPS/8443"
        moduleBffs -> mlflow "mlflow module" "HTTPS/8443"
        moduleBffs -> trusty "eval-hub module" "HTTPS/443"
        moduleBffs -> dsp "automl, autorag" "HTTPS/8443"
        moduleBffs -> genAi "gen-ai, maas, agent-ops" "HTTPS/443,8443"
        moduleBffs -> storage "data-connect-hub, autorag, gen-ai" "HTTPS/443, gRPC, PostgreSQL"
        backend -> kserve "Serving UI (via K8s API)" "CRD CRUD"

        rhodsOperator -> operator "Installs via bootstrap Helm chart, creates Dashboard CR" "HTTPS/6443"
        operator -> k8sApi "Watches Dashboard/DSC/GatewayConfig/APIServer, applies manifests via SSA" "HTTPS/6443 SA token"
        k8sApi -> webhook "Validating admission" "HTTPS/9443"
        serviceCa -> dashboard "Issues serving certificates"
    }

    views {
        systemContext dashboard "SystemContext" {
            include *
            autoLayout
        }

        container dashboard "Containers" {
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
                color #ffffff
            }
            element "Internal ODH" {
                background #7ed321
                color #000000
            }
        }
    }
}
