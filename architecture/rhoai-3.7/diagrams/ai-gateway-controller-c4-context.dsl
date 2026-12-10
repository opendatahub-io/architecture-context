workspace "ai-gateway-controller" "RHOAI 3.7 - control plane for External Models in the AI Gateway / MaaS stack" {
    model {
        user = person "Platform / Model Admin" "Creates ExternalProvider, ExternalModel and AIGuardrail resources"
        apiClient = person "MaaS API Consumer" "Calls external models through the MaaS Gateway"
        portalUser = person "Portal User" "Signs in to the MaaS consumer portal via OIDC"

        agc = softwareSystem "ai-gateway-controller" "Reconciles ExternalProvider, ExternalModel and AIGuardrail; renders a per-tenant Praxis ExtProc dataplane and consumer-portal auth proxy" {
            manager = container "manager" "controller-runtime manager; metrics 8443/TCP HTTPS, health 8081/TCP" "Go"
            tenantRec = container "Tenant reconciler" "Renders and SSA-applies per-tenant praxis-extproc; IPP to Praxis handoff; HPAs; guardrail callouts" "Go (pkg/tenant)"
            emRec = container "ExternalModel / ExternalProvider reconcilers" "Overlay envelope ConfigMap, ExternalName Service, ServiceEntry, DestinationRule, HTTPRoutes, EnvoyFilters, credential copies, staged withdrawal" "Go (pkg/controller)"
            grRec = container "AIGuardrail reconciler" "Validates AIGuardrail against NemoGuardrails; writes status" "Go (pkg/guardrail)"
            cpRec = container "Consumer portal reconciler" "Applies kube-auth-proxy slice, HTTPRoutes, AuthPolicies; builds OIDC creds Secret" "Go (pkg/consumerportal)"
            render = container "Render / publisher / envelope" "krusty kustomize build of vendored manifests, placeholder post-render, SSA, SHA-256 envelope" "Go library"
            preAuth = container "payload-pre-processing (managed)" "Pre-auth Envoy ExtProc; model extraction; gRPC 9004/TCP TLS" "Rust (praxis-extproc)"
            postAuth = container "payload-processing (managed)" "Post-auth Envoy ExtProc; intelligent_route, credential_inject, guardrails; gRPC 9004/TCP TLS" "Rust (praxis-extproc)"
            authProxy = container "maas-consumer-portal-auth-proxy (managed)" "OIDC session proxy; HTTPS 4180/TCP" "kube-auth-proxy"
        }

        k8s = softwareSystem "Kubernetes API" "Watches, server-side apply, pod logs" "External"
        gateway = softwareSystem "MaaS Gateway (Envoy / Istio)" "maas-default-gateway in openshift-ingress" "External"
        kuadrant = softwareSystem "Kuadrant / Authorino" "AuthPolicy enforcement" "External"
        serviceCA = softwareSystem "OpenShift service-ca" "Serving certificates" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scraping" "External"
        providers = softwareSystem "External LLM Providers" "OpenAI, Anthropic, Azure, Bedrock, Vertex" "External"
        oidc = softwareSystem "OIDC Issuer" "Identity provider for the consumer portal" "External"

        aiGatewayOperator = softwareSystem "ai-gateway-operator" "Deploys ai-gateway-controller (config/self)" "Internal ODH"
        maasController = softwareSystem "maas-controller" "MaasTenantConfig, AITenant, MaaSModelRef, MaaSSubscription; installs inference CRDs" "Internal ODH"
        trustyai = softwareSystem "TrustyAI NeMo Guardrails" "NemoGuardrails CR and /v1/checks service" "Internal ODH"
        dashboard = softwareSystem "odh-dashboard (maas-portal)" "Consumer portal UI" "Internal ODH"
        odhOperator = softwareSystem "opendatahub-operator" "DSCInitialization applicationsNamespace" "Internal ODH"

        user -> k8s "Creates ExternalProvider / ExternalModel / AIGuardrail" "HTTPS/6443"
        apiClient -> gateway "Inference requests" "HTTPS/443, MaaS API key"
        portalUser -> gateway "/maas-portal, /oauth2" "HTTPS/443"

        aiGatewayOperator -> agc "Deploys"
        manager -> tenantRec "Hosts"
        manager -> emRec "Hosts"
        manager -> grRec "Hosts"
        manager -> cpRec "Hosts"
        tenantRec -> render "Uses"
        emRec -> render "Uses"
        cpRec -> render "Uses"
        render -> k8s "Server-side apply" "HTTPS/6443, SA token"
        emRec -> k8s "Watches, reads ExtProc pod logs" "HTTPS/6443"
        tenantRec -> maasController "Annotation handshake on MaasTenantConfig" "via Kubernetes API"
        grRec -> trustyai "Validates NemoGuardrails" "via Kubernetes API"
        cpRec -> odhOperator "Reads DSCInitialization" "via Kubernetes API"
        tenantRec -> preAuth "Renders and applies"
        tenantRec -> postAuth "Renders and applies"
        cpRec -> authProxy "Renders and applies"

        gateway -> preAuth "ext_proc" "gRPC/9004 TLS"
        gateway -> kuadrant "Auth check" "gRPC/50051"
        gateway -> postAuth "ext_proc" "gRPC/9004 TLS"
        postAuth -> trustyai "POST /v1/checks" "HTTPS/443, projected SA token"
        gateway -> providers "Provider hop" "HTTPS/443 TLS SIMPLE + SNI, injected credential"
        kuadrant -> authProxy "/oauth2/auth" "HTTPS/4180"
        authProxy -> oidc "Login / token exchange" "HTTPS/443"
        gateway -> dashboard "maas-portal backend" "HTTPS/8443"
        serviceCA -> agc "Issues serving certificates"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443 Bearer"
        prometheus -> postAuth "Scrapes /metrics" "HTTP/9090 Bearer"
    }

    views {
        systemContext agc "SystemContext" {
            include *
            autoLayout
        }

        container agc "Containers" {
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
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
