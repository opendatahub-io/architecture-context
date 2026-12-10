workspace "ai-gateway-payload-processing" "RHOAI 3.7 - Envoy ext_proc payload processor for AI Gateway / MaaS" {
    model {
        client = person "API Client" "Calls MaaS model endpoints (OpenAI-format)"
        admin = person "Platform Admin / Model Owner" "Creates ExternalProvider, ExternalModel and credential Secrets"

        ipp = softwareSystem "ai-gateway-payload-processing" "Resolves, translates and authenticates AI Gateway requests to external providers; reconciles routing resources" {
            extproc = container "ext_proc gRPC Server" "envoy.service.ext_proc.v3.ExternalProcessor on 9004/TCP, runs IPP plugin chain" "Go, gRPC"
            health = container "Health gRPC Server" "grpc.health.v1.Health on 9005/TCP" "Go, gRPC"
            plugins = container "IPP Plugin Chain" "headers-guard, body-field-to-header, model-provider-resolver, stream-usage-enforcer, api-translation, apikey-injection" "Go"
            providerCtrl = container "external-provider-controller" "ExternalProvider -> ExternalName Service, ServiceEntry, DestinationRule" "Go, controller-runtime"
            modelCtrl = container "external-model-controller" "ExternalModel -> HTTPRoute on MaaS Gateway" "Go, controller-runtime"
            legacyCtrl = container "legacy-migration controller" "Migrates maas.opendatahub.io ExternalModels (conditional)" "Go, controller-runtime"
        }

        gateway = softwareSystem "MaaS Gateway (Envoy)" "maas-default-gateway in openshift-ingress" "Internal RHOAI"
        authorino = softwareSystem "Kuadrant / Authorino" "End-user authentication WASM plugin, precedes ext_proc" "External"
        agc = softwareSystem "ai-gateway-controller" "Co-owner of ExternalProvider/ExternalModel via finalizers" "Internal RHOAI"
        epp = softwareSystem "llm-d EPP / Inference Scheduler" "Hub-mode endpoint handoff" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "CRs, Secrets, Services, HTTPRoutes, Istio resources" "External"
        istio = softwareSystem "Istio" "EnvoyFilter, ServiceEntry, DestinationRule TLS origination" "External"
        providers = softwareSystem "External Model Providers" "OpenAI, Anthropic, Azure OpenAI, AWS Bedrock, Vertex AI, remote MaaS" "External"
        google = softwareSystem "Google OAuth2" "oauth2.googleapis.com token endpoint" "External"
        nemo = softwareSystem "NeMo Guardrails" "Optional content safety checks" "External"
        metering = softwareSystem "External Metering API" "Optional entitlement/balance checks" "External"

        client -> gateway "Inference requests" "HTTPS/443, MaaS token"
        admin -> k8s "Creates CRs and Secrets" "HTTPS/6443"
        gateway -> authorino "Authenticates requests" "WASM filter"
        gateway -> extproc "ext_proc callout" "gRPC/9004, optional TLS, no auth"
        gateway -> health "Health checks" "gRPC/9005"
        gateway -> providers "Forwards mutated requests" "HTTPS/443, TLS via DestinationRule"
        extproc -> plugins "Executes"
        plugins -> k8s "Informers for CRs and labeled Secrets" "HTTPS/6443"
        plugins -> google "Mints Vertex AI tokens" "HTTPS/443"
        plugins -> nemo "Guardrail checks (optional)" "HTTPS"
        plugins -> metering "Entitlement checks (optional)" "HTTP(S)"
        plugins -> epp "Hub-mode dynamic metadata handoff"
        providerCtrl -> k8s "Applies Service, ServiceEntry, DestinationRule" "HTTPS/6443"
        modelCtrl -> k8s "Applies HTTPRoute" "HTTPS/6443"
        legacyCtrl -> k8s "Migrates legacy CRs" "HTTPS/6443"
        providerCtrl -> istio "Configures egress"
        agc -> k8s "Co-manages ExternalProvider/ExternalModel"
    }

    views {
        systemContext ipp "SystemContext" {
            include *
            autoLayout
        }

        container ipp "Containers" {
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
                background #6fa8dc
                color #ffffff
            }
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
