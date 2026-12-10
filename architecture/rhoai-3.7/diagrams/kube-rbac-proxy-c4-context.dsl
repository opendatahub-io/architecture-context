workspace "kube-rbac-proxy (RHOAI 3.7)" "System context for the kube-rbac-proxy authentication/authorization sidecar" {
    model {
        caller = person "API Client" "User, service or Prometheus calling a protected RHOAI workload"

        krp = softwareSystem "kube-rbac-proxy" "Sidecar HTTPS reverse proxy: TokenReview/x509/OIDC authentication and static + SubjectAccessReview authorization before forwarding to a single upstream" {
            proxy = container "kube-rbac-proxy" "TLS termination, handler chain (timeouts, header strip, allow/ignore paths, authN, authZ, identity headers) and reverse proxy" "Go binary, cmd/kube-rbac-proxy, 8443/TCP"
            authn = container "pkg/authn" "Delegating TokenReview authenticator (2m cache, optional client-CA x509) or OIDC JWT authenticator" "Go package"
            authz = container "pkg/authz" "Format1/Format2 config, static authorizer, SAR authorizer (5m allow / 30s deny cache)" "Go package"
            audit = container "pkg/audit" "OCSF 1.9.0 API Activity audit logger, bounded 1024-event queue to stdout" "Go package"
            tlsPkg = container "pkg/tls" "Serving certificate reloader and curve preference parsing" "Go package"

            proxy -> authn "Authenticates requests"
            proxy -> authz "Authorizes requests"
            proxy -> audit "Emits audit events"
            tlsPkg -> proxy "Provides serving certificate"
        }

        gateway = softwareSystem "RHOAI Gateway / HTTPRoute" "Gateway API ingress (Envoy) routing platform traffic to the sidecar" "Internal RHOAI"
        operators = softwareSystem "rhods-operator and component operators" "Inject the odh-kube-rbac-proxy sidecar and project TLS profile and auth flags (e.g. odh-notebook-controller)" "Internal RHOAI"
        upstream = softwareSystem "Protected application container" "Workload in the same pod receiving authorized traffic on localhost" "Internal RHOAI"
        kubeApi = softwareSystem "Kubernetes API server" "TokenReview and SubjectAccessReview" "External"
        oidc = softwareSystem "OIDC Identity Provider" "Discovery and JWKS for JWT verification (optional)" "External"
        logging = softwareSystem "Log collection" "Collects OCSF audit JSON from stdout (optional)" "External"
        konflux = softwareSystem "Konflux / konflux-central" "Builds quay.io/rhoai/odh-kube-rbac-proxy-rhel10" "Internal RHOAI"

        caller -> gateway "Sends requests" "HTTPS/443"
        caller -> proxy "Calls directly in-cluster" "HTTPS/8443, Bearer / mTLS"
        gateway -> proxy "Routes traffic" "HTTPS/8443, TLS 1.2+"
        operators -> krp "Injects sidecar and configures flags"
        authn -> kubeApi "TokenReview" "HTTPS/6443, SA token"
        authz -> kubeApi "SubjectAccessReview" "HTTPS/6443, SA token"
        authn -> oidc "Fetches discovery/JWKS" "HTTPS/443"
        proxy -> upstream "Forwards authorized requests" "HTTP/8080 localhost (optional TLS/mTLS/h2c)"
        audit -> logging "Writes OCSF events" "stdout JSON"
        konflux -> krp "Builds container image"
    }

    views {
        systemContext krp "SystemContext" {
            include *
            autoLayout
        }

        container krp "Containers" {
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
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
