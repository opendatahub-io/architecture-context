workspace "Models-as-a-Service (RHOAI 3.7)" "Gateway API / Kuadrant policy layer for subscription-governed LLM access" {
    model {
        consumer = person "API Consumer" "Calls models with sk-oai-* API keys or OpenShift/OIDC tokens"
        admin = person "Platform / Tenant Admin" "Declares MaaSModelRef, MaaSAuthPolicy, MaaSSubscription, AITenant CRs"

        maas = softwareSystem "Models-as-a-Service" "Subscription-governed, API-key-authenticated, rate-limited multi-tenant model service" {
            controller = container "maas-controller" "Reconciles MaaS CRs into Kuadrant policies, HTTPRoutes, InferenceObjectives, Istio config; deploys MaaS operands; validating webhooks" "Go controller-runtime"
            maasApi = container "maas-api" "Per-tenant API: mint/list/revoke sk-oai-* keys, list models/subscriptions, Authorino validation callback" "Go Gin, HTTPS 8443"
            cleanup = container "maas-api-key-cleanup" "Purges expired ephemeral keys every 15 min" "CronJob"
            discovery = container "maas-discovery" "Optional tenant/Gateway discovery (/v1/tenants)" "Go Gin, HTTPS 8443"
            lokiProxy = container "usage-logs tenancy proxy" "Tenant-scoped proxy in front of LokiStack" "Python"
            database = container "PostgreSQL" "API key metadata (hashed), shared across tenants with tenant column" "Customer-provided PostgreSQL" "Database"
        }

        rhoaiOperator = softwareSystem "AI Gateway operator / rhods-operator" "Deploys maas-controller via DSC aigateway.modelsAsAService" "Internal ODH"
        gateway = softwareSystem "OpenShift Gateway API" "maas-default-gateway and tenant Gateways (Istio-based Envoy)" "External"
        kuadrant = softwareSystem "Kuadrant / RHCL" "Authorino (AuthPolicy) and Limitador (TokenRateLimitPolicy)" "External"
        istio = softwareSystem "Istio" "EnvoyFilter, DestinationRule, ServiceEntry" "External"
        ipp = softwareSystem "Payload Processing (IPP)" "Envoy ext_proc body-based model routing / API translation" "Internal ODH"
        kserve = softwareSystem "KServe" "LLMInferenceService model backends" "Internal ODH"
        llmd = softwareSystem "llm-d router" "InferenceObjective flow-control priority" "Internal ODH"
        aiGatewayController = softwareSystem "ai-gateway-controller" "AIGuardrail plans" "Internal ODH"
        k8s = softwareSystem "Kubernetes API" "Resource reconciliation, TokenReview, SAR" "External"
        extProviders = softwareSystem "External LLM Providers" "Third-party model endpoints" "External"
        oidc = softwareSystem "OIDC Issuers" "Per-tenant identity providers" "External"
        observability = softwareSystem "Observability Stack" "OpenTelemetry, Perses, LokiStack, Prometheus" "External"

        consumer -> gateway "Inference and maas-api requests" "HTTPS/443"
        admin -> k8s "Creates MaaS CRs" "HTTPS/6443"
        rhoaiOperator -> controller "Deploys"
        gateway -> kuadrant "ext_authz / rate limiting" "gRPC"
        gateway -> ipp "ext_proc (fail-open)" "gRPC/9004 TLS skip-verify"
        gateway -> maasApi "Routes /maas-api/* with trusted X-MaaS-* headers" "HTTPS/8443 TLS skip-verify"
        gateway -> kserve "Inference" "HTTP/8000"
        gateway -> extProviders "Inference via ServiceEntry" "HTTPS/443"
        kuadrant -> maasApi "API key validation callback" "HTTPS/8443"
        kuadrant -> k8s "TokenReview" "HTTPS/6443"
        maasApi -> database "Stores/looks up key hashes" "PostgreSQL/5432"
        maasApi -> gateway "Model access probes" "HTTPS/443"
        maasApi -> k8s "Informers, TokenReview, SAR" "HTTPS/6443"
        maasApi -> observability "Loki reads, traces" "HTTPS/OTLP"
        cleanup -> maasApi "POST /internal/v1/api-keys/cleanup" "HTTPS/8443"
        discovery -> k8s "Watch AITenants/Gateways, TokenReview/SAR" "HTTPS/6443"
        lokiProxy -> observability "Tenant-scoped Loki queries" "HTTPS"
        controller -> k8s "Reconciles CRs, creates RBAC/Deployments/policies" "HTTPS/6443"
        k8s -> controller "Validating webhooks" "HTTPS/443->9443"
        controller -> maasApi "Deploys per tenant"
        controller -> discovery "Deploys (optional)"
        controller -> cleanup "Deploys"
        controller -> lokiProxy "Deploys (optional)"
        controller -> ipp "Deploys IPP + EnvoyFilter"
        controller -> kuadrant "Creates AuthPolicy, TokenRateLimitPolicy" "via Kubernetes API"
        controller -> gateway "Creates HTTPRoutes" "via Kubernetes API"
        controller -> istio "Creates EnvoyFilter, DestinationRule, ServiceEntry" "via Kubernetes API"
        controller -> kserve "Watches LLMInferenceService" "via Kubernetes API"
        controller -> llmd "Creates InferenceObjective" "via Kubernetes API"
        controller -> aiGatewayController "Reads AIGuardrail" "via Kubernetes API"
        controller -> oidc "OIDC discovery probe" "HTTPS/443"
        controller -> observability "Creates collectors, dashboards, monitors" "via Kubernetes API"
    }

    views {
        systemContext maas "SystemContext" {
            include *
            autoLayout
        }

        container maas "Containers" {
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
            element "Database" {
                shape cylinder
                background #f5a623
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
