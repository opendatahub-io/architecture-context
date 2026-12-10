workspace {
    model {
        user = person "RHOAI User" "Accesses RHOAI web applications through a browser"
        machineClient = person "Programmatic Client" "Pod or CLI using a ServiceAccount, OIDC or OpenShift bearer token"

        kubeAuthProxy = softwareSystem "kube-auth-proxy" "FIPS-oriented authentication reverse proxy (OIDC and OpenShift OAuth), fork of oauth2-proxy. Authentication only." {
            proxy = container "Proxy Server" "Router, listeners (127.0.0.1:4180 HTTP, optional HTTPS and metrics), /oauth2 endpoints" "Go, gorilla/mux, alice"
            oidcProvider = container "OIDC Provider" "Generic OIDC login, redeem/refresh, JWT verification" "Go, go-oidc"
            openshiftProvider = container "OpenShift Provider" "OpenShift OAuth discovery, code redeem, user/group enrichment, token deletion on logout" "Go"
            tokenReview = container "TokenReview Validator" "Validates SA bearer tokens with singleflight and 10s TTL cache (opt-in)" "Go, client-go"
            sessionStore = container "Session Store" "Encrypted cookie sessions (default) or Redis tickets" "Go"
            upstreamProxy = container "Upstream Proxy" "Reverse proxy to http(s), file or static upstreams with identity headers" "Go"
        }

        gateway = softwareSystem "RHOAI Gateway" "data-science-gateway (Envoy, Gateway API) with EnvoyFilter ext_authz" "Internal RHOAI"
        operator = softwareSystem "rhods-operator" "Deploys kube-auth-proxy and Gateway ext_authz configuration" "Internal RHOAI"
        k8sApi = softwareSystem "Kubernetes API Server" "TokenReview, OpenShift user and OAuthAccessToken APIs" "Platform"
        openshiftOAuth = softwareSystem "OpenShift OAuth Server" "OAuth2 authorization server" "Platform"
        oidcIdp = softwareSystem "External OIDC IdP" "Keycloak, Entra ID, etc." "External"
        redis = softwareSystem "Redis / Valkey" "Optional shared session store" "External"
        upstream = softwareSystem "Upstream Applications" "Backend components protected by the proxy" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus" "Metrics scraping" "Platform"

        user -> gateway "Accesses RHOAI apps" "HTTPS/443"
        user -> kubeAuthProxy "Login flow /oauth2/start, /oauth2/callback" "HTTPS"
        machineClient -> kubeAuthProxy "Bearer token requests" "HTTP(S)/4180 or via Gateway"
        gateway -> proxy "ext_authz GET /oauth2/auth" "HTTP(S)/4180"
        gateway -> upstream "Routes authenticated requests" "HTTP(S)"
        operator -> kubeAuthProxy "Deploys and configures"

        proxy -> sessionStore "Loads/saves sessions"
        proxy -> oidcProvider "Verifies OIDC sessions/JWTs"
        proxy -> openshiftProvider "Verifies OpenShift sessions/tokens"
        proxy -> tokenReview "Validates SA tokens"
        proxy -> upstreamProxy "Forwards authenticated requests"

        oidcProvider -> oidcIdp "Discovery, JWKS, token, refresh" "HTTPS/443"
        openshiftProvider -> openshiftOAuth "Authorize and redeem code" "HTTPS/443"
        openshiftProvider -> k8sApi "users/~, delete OAuthAccessToken" "HTTPS/443"
        tokenReview -> k8sApi "Create TokenReview" "HTTPS/443 or 6443"
        sessionStore -> redis "Session tickets (optional)" "TCP/6379, optional TLS"
        upstreamProxy -> upstream "Proxied traffic with identity headers" "HTTP(S)"
        prometheus -> proxy "Scrapes /metrics (optional listener)" "HTTP(S)"
    }

    views {
        systemContext kubeAuthProxy "SystemContext" {
            include *
            autoLayout
        }

        container kubeAuthProxy "Containers" {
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
            element "Platform" {
                background #f5a623
            }
            element "Person" {
                shape person
            }
        }
    }
}
