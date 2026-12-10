workspace "praxis-grid" "AI Grid Network (Praxis Grid) - multi-site inference routing control plane" {
    model {
        admin = person "Grid Admin / Deployer" "Creates GridNetwork, InferenceProvider, AgentToolProvider and SiteInvite resources; mints enrollment tokens"
        client = person "Inference Client" "Sends OpenAI/Anthropic-compatible inference requests"

        praxisGrid = softwareSystem "praxis-grid (AI Grid Network)" "Discovers inference providers across sites, gossips availability over SWIM, scores candidates and publishes routing overlays for Praxis AI gateways" {
            operator = container "grid-operator" "Reconciles grid.praxis.fast CRDs; SWIM membership; mTLS signals server; provider probing; overlay publication; site identity renewal. Leader-elected." "Rust, kube-rs" "Operator"
            enrollment = container "grid-enrollment" "Site-identity CA and signer; enrollment tokens, CSR signing, rotations; SiteInvite controller" "Rust, axum" "Optional"
            overlaySync = container "grid-overlay-sync" "Sidecar: validates the routing-overlay ConfigMap and atomically writes routing-overlay.json" "Rust" "Sidecar"
            gridGateway = container "grid-gateway" "Project-owned Praxis data-plane gateway (consumer or provider mode) with ai-grid-filters" "Rust, Praxis 0.8 / Pingora" "Optional"
            dashboard = container "grid-fleet-dashboard" "Hub UI showing site health from Prometheus" "Rust + React" "Optional"
            database = container "grid-db" "Enrollment store: tokens, enrollments, CA anchor" "PostgreSQL 16" "Database"
            mock = container "grid-mock-providers" "Mock OpenAI/Anthropic/Bedrock/Vertex endpoints" "Rust" "Test"
        }

        k8s = softwareSystem "Kubernetes API" "CRDs, ConfigMaps, Secrets, Leases, EndpointSlices, TokenReview/SAR" "External"
        peerSites = softwareSystem "Peer grid sites" "grid-operators and provider gateways in other clusters" "Peer"
        praxisAI = softwareSystem "Praxis AI gateway" "ghcr.io/praxis-proxy/ai - primary consumer of routing overlays" "Internal Platform"
        llmd = softwareSystem "llm-d EPP / inference pools" "Private inference backends exposing health, /v1/models and metrics" "Internal Platform"
        extAPIs = softwareSystem "External inference APIs" "OpenAI, Anthropic, Bedrock, Vertex" "External"
        mcp = softwareSystem "MCP servers" "Agent tool endpoints" "External"
        prometheus = softwareSystem "Prometheus / OpenShift monitoring" "Metrics scraping and PromQL" "Internal Platform"
        serviceCA = softwareSystem "OpenShift service-ca" "Issues operator metrics serving certificate" "Internal Platform"
        oauthProxy = softwareSystem "OpenShift oauth-proxy" "Dashboard authentication with OpenShift SAR" "Internal Platform"
        certManager = softwareSystem "cert-manager" "Optional alternative site identity issuance" "External"
        acm = softwareSystem "Open Cluster Management" "Optional distribution of enrollment TLS Secrets" "External"

        admin -> k8s "Creates grid CRs" "kubectl / HTTPS 443"
        admin -> enrollment "Mints/revokes enrollment tokens" "HTTPS 8443, admin bearer"
        client -> praxisAI "Inference requests" "HTTPS 8080 / Route 443, API key or client cert"
        client -> gridGateway "Inference requests" "HTTPS 8080, API key or client cert"

        operator -> k8s "Watches CRDs; writes status, overlay/serving ConfigMaps, site Secret, Lease, EndpointSlices" "HTTPS 443, SA token"
        operator -> peerSites "Membership and CRDT state gossip" "SWIM 7946/UDP, AES-256-GCM + ECDSA P-256"
        operator -> peerSites "Polls /v1/site/signals and /v1/site/providers" "HTTPS 9091, mTLS pin/SPIFFE"
        peerSites -> operator "Gossip and signals polling" "SWIM 7946/UDP, HTTPS 9091 mTLS"
        operator -> llmd "Health, /v1/models, queue depth and KV-cache metrics" "HTTP/HTTPS, SA TokenRequest token / bearer"
        operator -> mcp "tools/list discovery" "MCP Streamable HTTP, bearer/mTLS"
        operator -> enrollment "Enroll and rotate site certificate" "HTTPS 8443, site token / mTLS"
        enrollment -> database "Stores tokens and enrollments" "Postgres 5432, TLS verify-full"
        enrollment -> k8s "TokenReview/SAR, Secrets, SiteInvite" "HTTPS 443"
        overlaySync -> k8s "Watches overlay ConfigMap" "HTTPS 443, SA token"
        overlaySync -> praxisAI "Writes routing-overlay.json" "Shared volume file"
        gridGateway -> operator "Polls local signals" "HTTPS 9091, mTLS local leaf"
        gridGateway -> peerSites "Cross-site inference forwarding" "HTTPS 8080, mTLS grid SVID"
        gridGateway -> llmd "Final-hop provider calls" "HTTP/HTTPS, injected bearer"
        gridGateway -> extAPIs "Final-hop external calls" "HTTPS 443, bearer from Secret"
        praxisAI -> peerSites "Cross-site inference forwarding" "HTTPS 8080, mTLS grid SVID"
        praxisAI -> extAPIs "External API calls" "HTTPS 443"
        dashboard -> prometheus "PromQL queries" "HTTPS 443, bearer token"
        prometheus -> operator "Scrapes /metrics" "HTTPS 9090, service-ca TLS"
        serviceCA -> operator "Metrics serving cert" "Annotation"
        oauthProxy -> dashboard "Authenticated proxy" "HTTPS 8443 -> HTTP 8080"
        certManager -> operator "Optional site identity issuance" "Certificate CRD"
        acm -> enrollment "Optional TLS Secret distribution" "Policy CRD"
    }

    views {
        systemContext praxisGrid "SystemContext" {
            include *
            autoLayout
        }

        container praxisGrid "Containers" {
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
            element "Optional" {
                background #6fa8dc
            }
            element "Sidecar" {
                background #6fa8dc
            }
            element "Test" {
                background #cccccc
                color #000000
            }
            element "Database" {
                shape Cylinder
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal Platform" {
                background #7ed321
                color #000000
            }
            element "Peer" {
                background #9673a6
                color #ffffff
            }
        }
    }
}
