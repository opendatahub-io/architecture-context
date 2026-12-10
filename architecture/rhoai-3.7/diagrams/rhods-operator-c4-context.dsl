workspace "rhods-operator (RHOAI 3.7)" "Platform operator for Red Hat OpenShift AI" {
    model {
        admin = person "Platform Admin" "Installs and configures RHOAI via DSCInitialization / DataScienceCluster / GatewayConfig / Auth"
        user = person "Data Scientist / RHOAI User" "Uses RHOAI UIs and APIs through the platform Gateway"

        rhodsOperator = softwareSystem "rhods-operator" "RHOAI platform operator: module orchestrator, platform ingress/auth stack, monitoring and admission" {
            manager = container "manager" "Hosts DSCI, DSC, Platform, PlatformModule, Kueue, Gateway, Auth, Monitoring and setup reconcilers" "Go, controller-runtime v0.25.2"
            webhooks = container "Admission and conversion webhooks" "DSC/DSCI/GatewayConfig/HWP validation, DSC defaulting, monitor label injection, Platform conversion" "Go, HTTPS 9443/TCP"
            payload = container "Embedded payload" "Prefetched Helm charts and kustomize manifests for module operators" "/opt/charts, /opt/manifests"
            kubeAuthProxy = container "kube-auth-proxy" "OAuth2/OIDC auth proxy; Envoy ext_authz target" "oauth2-proxy, HTTPS 8443/TCP"
            dashboardRedirect = container "dashboard-redirect" "301 redirects legacy hostnames to rh-ai.<domain>" "nginx, HTTP 8080/TCP"
            cloudmanager = container "cloudmanager" "XKS-only: installs cert-manager, LWS, Sail, Gateway API, RHCL via Helm" "Go, controller-runtime"
        }

        kubeApi = softwareSystem "Kubernetes API Server" "Cluster control plane" "External"
        olm = softwareSystem "OLM" "Installs the operator; Subscription/CSV detection" "External"
        gatewayCtrl = softwareSystem "OpenShift Gateway API controller (Istio/OSSM)" "Implements data-science-gateway-class Envoy data plane" "External"
        router = softwareSystem "OpenShift Router" "Exposes Gateway via reencrypt Route and legacy edge Routes" "External"
        oauth = softwareSystem "OpenShift OAuth" "Cluster identity provider (OAuthClient data-science)" "External"
        oidc = softwareSystem "External OIDC IdP" "Federated login (OIDC mode)" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Serving certificates for webhook, metrics, proxy, gateway service" "External"
        certManager = softwareSystem "cert-manager" "Gateway certificates on XKS" "External"
        prometheus = softwareSystem "Prometheus / COO / Perses / Tempo / OpenTelemetry" "Platform monitoring stack" "External"

        moduleOperators = softwareSystem "RHOAI module operators" "dashboard, workbenches, kserve, aipipelines, trustyai, ray, trainer, spark, mlflow, ogx, aigateway, aihub, mcplifecycle, data, databaseservice" "Internal RHOAI"
        dashboard = softwareSystem "odh-dashboard" "Primary UI behind the platform Gateway" "Internal RHOAI"
        kueue = softwareSystem "Red Hat build of Kueue" "Workload queueing" "Internal RHOAI"
        maas = softwareSystem "Models-as-a-Service / Kuadrant (RHCL)" "Admin-group policy roles" "Internal RHOAI"
        modelController = softwareSystem "odh-model-controller / workbenches-operator" "Own hardware-profile admission for ISVC/LLMISVC and Notebooks" "Internal RHOAI"

        admin -> kubeApi "Creates DSCI, DSC, GatewayConfig, Auth" "HTTPS/6443"
        user -> router "Accesses rh-ai.<domain>" "HTTPS/443"
        olm -> manager "Installs and upgrades (CSV)"
        kubeApi -> webhooks "Admission / conversion requests" "HTTPS/443->9443"
        manager -> kubeApi "Watches and SSA-applies all resources" "HTTPS/6443, SA token"
        manager -> payload "Renders module operators from"
        manager -> moduleOperators "Deploys and aggregates component CR status" "Kubernetes API"
        manager -> kueue "Configures Kueue CRs" "Kubernetes API"
        manager -> gatewayCtrl "Creates GatewayClass, Gateway, EnvoyFilter, DestinationRule" "Kubernetes API"
        manager -> router "Creates reencrypt and redirect Routes" "Kubernetes API"
        manager -> oauth "Registers OAuthClient data-science; reads Authentication config" "Kubernetes API"
        manager -> serviceCa "Requests serving certs via annotations"
        manager -> certManager "Creates Certificates/Issuers (XKS)" "Kubernetes API"
        manager -> prometheus "Manages monitoring stack CRs" "Kubernetes API"
        manager -> maas "Creates admin-group Roles/RoleBindings" "Kubernetes API"
        manager -> kubeAuthProxy "Deploys"
        manager -> dashboardRedirect "Deploys"
        router -> gatewayCtrl "Forwards to Gateway Envoy" "HTTPS/443 reencrypt"
        router -> dashboardRedirect "Legacy hostnames" "HTTP/8080"
        gatewayCtrl -> kubeAuthProxy "ext_authz /oauth2/auth" "HTTPS/8443"
        gatewayCtrl -> dashboard "Forwards authenticated requests with Bearer token" "HTTPS/8443"
        kubeAuthProxy -> oauth "Login / token exchange" "HTTPS/443"
        kubeAuthProxy -> oidc "Discovery / token exchange" "HTTPS/443"
        kubeAuthProxy -> kubeApi "TokenReview" "HTTPS/6443"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443, Bearer"
        modelController -> kubeApi "Hardware-profile admission (handed off from rhods-operator)"
        cloudmanager -> certManager "Installs via Helm (XKS)"
    }

    views {
        systemContext rhodsOperator "SystemContext" {
            include *
            autoLayout
        }

        container rhodsOperator "Containers" {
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
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
