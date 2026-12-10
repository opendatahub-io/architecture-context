workspace "praxis-ai-grid-operator" "AI Grid Network (AGN) - RHOAI 3.7 (Technical Preview)" {
    model {
        providerAdmin = person "Provider Admin" "Mints site invites, declares providers and grid networks"
        client = person "Inference Client" "Sends OpenAI/Anthropic-style inference requests"

        agn = softwareSystem "praxis-ai-grid-operator (AGN)" "Multi-site control plane: discovers inference/tool providers, gossips state over SWIM/CRDT, scores providers and publishes versioned routing overlays" {
            operator = container "grid-operator" "Reconciles grid.praxis.fast CRDs; SWIM node; provider discovery and scoring; overlay publication; leader election; enrollment client" "Rust, kube-rs (odh-praxis-ai-grid-operator-rhel9)"
            enrollment = container "enrollment" "Hub-side grid CA signer: mints/revokes invites, signs site CSRs, renews certificates" "Rust, axum (odh-praxis-ai-grid-enrollment-rhel9)"
            gridGateway = container "grid-gateway" "Operator-configured data-plane gateway with grid routing filters" "Rust, Praxis/Pingora (odh-praxis-ai-grid-gateway-rhel9)"
            overlaySync = container "overlay-sync" "Sidecar: watches overlay ConfigMap and writes a reloadable file (not built by Konflux)" "Rust"
            overlay = container "Routing overlay ConfigMap" "Versioned, content-addressed routing overlay (routing-overlay.json, routing-config.json)" "Kubernetes ConfigMap" "Datastore"
        }

        k8s = softwareSystem "Kubernetes / OpenShift API" "Site and hub API servers" "External"
        peers = softwareSystem "Peer AGN sites" "Other clusters running grid-operator and provider gateways" "External"
        postgres = softwareSystem "PostgreSQL" "Invite hashes and enrollment/audit records" "External"
        providers = softwareSystem "Inference / MCP providers" "vLLM, external APIs, MCP servers" "External"
        llmd = softwareSystem "llm-d EPP / inference pools" "Queue depth and KV-cache metrics" "Internal RHOAI"
        praxis = softwareSystem "Praxis AI gateway" "Consumes routing overlays and routes requests" "Internal RHOAI"
        monitoring = softwareSystem "OpenShift Monitoring" "User workload monitoring" "Internal RHOAI"
        maas = softwareSystem "MaaS" "Shared maas-db-config naming convention" "Internal RHOAI"

        providerAdmin -> enrollment "Mints invite tokens" "HTTPS/8443, Bearer TokenReview+SAR"
        providerAdmin -> k8s "Creates GridNetwork, GridSite, InferenceProvider, AgentToolProvider, SiteInvite" "kubectl/HTTPS"
        client -> gridGateway "Inference requests" "HTTPS, API key / JWT"

        operator -> k8s "Watches CRDs; writes ConfigMaps, Secrets, EndpointSlices, Leases; patches grid-gateway" "HTTPS/443, SA token"
        operator -> overlay "Publishes"
        operator -> peers "SWIM membership + CRDT state; signals polling" "UDP/7946 AES-256-GCM; HTTPS/9091 mTLS"
        peers -> operator "SWIM gossip; GET /v1/site/signals" "UDP/7946; HTTPS/9091 mTLS"
        operator -> enrollment "Enroll (CSR + invite), renew (site cert)" "HTTPS/8443, CA-pinned TLS"
        operator -> providers "Health, /v1/models, MCP tools/list, metrics" "HTTP(S), optional TLS/mTLS"
        operator -> llmd "Scrapes scoring metrics" "HTTP(S), 600s scraper SA token"
        enrollment -> postgres "Stores records" "Postgres/5432, TLS verify-full"
        enrollment -> k8s "TokenReview, SubjectAccessReview, CSR record" "HTTPS/443"
        enrollment -> maas "Follows DB config key naming"
        gridGateway -> overlay "Loads"
        overlaySync -> overlay "Watches"
        overlaySync -> praxis "Writes reloadable overlay file"
        gridGateway -> peers "Forwards to provider gateways" "HTTPS mTLS, SPIFFE"
        gridGateway -> providers "Final-hop calls" "HTTP(S)"
        monitoring -> operator "Scrapes /metrics" "HTTPS/9090, service CA"
    }

    views {
        systemContext agn "SystemContext" {
            include *
            autoLayout
        }

        container agn "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Datastore" {
                shape Cylinder
                background #f5a623
            }
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
        }
    }
}
