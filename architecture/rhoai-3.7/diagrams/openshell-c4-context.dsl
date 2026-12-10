workspace "OpenShell (RHOAI 3.7)" "Sandboxed, policy-enforced runtime for autonomous AI agents" {
    model {
        user = person "Data Scientist / Agent Developer" "Creates sandboxes, policies and providers via CLI, SDK or Dashboard"
        admin = person "Platform Admin" "Installs OpenShell via deploy/rhoai/install.py + Helm, approves policy changes"

        openshell = softwareSystem "OpenShell" "Gateway control plane that runs AI agent sandboxes as Kubernetes pods and enforces filesystem, process, network and credential policy" {
            gateway = container "openshell-gateway" "Control plane: gRPC OpenShell API + HTTP auth/discovery on 8080/TCP (TLS), health 8081, metrics 9090. Auth chain, sandbox JWT minting, policy store, Z3 prover, in-tree Kubernetes compute driver" "Rust (axum + tonic)"
            supervisor = container "openshell-supervisor" "Shared supervisor pool outside the agent workload: network proxy, L7 policy (OPA/Cedar), credential injection, OCSF events. 5500/TCP runtime" "Rust"
            sandbox = container "openshell-sandbox" "Statically linked runtime injected into agent pods: Landlock, seccomp, netns confinement" "Rust (static glibc)"
            cli = container "openshell-cli" "User CLI/TUI for sandbox lifecycle, policy, providers and gateway login" "Rust"
            certgen = container "certgen hook" "Helm hook generating gateway TLS, client CA/cert and Ed25519 JWT keys" "openshell-gateway generate-certs"
            db = container "Gateway Database" "Sandboxes, workspaces, policies, encrypted provider credentials (AES-256-GCM)" "PostgreSQL 15+ / SQLite" "Database"
        }

        dashboard = softwareSystem "OpenShell Dashboard" "Web UI for workspaces and sandboxes (separate chart, oauth2-proxy)" "Internal RHOAI"
        aso = softwareSystem "Agent Sandbox Operator" "Red Hat Build of Agent Sandbox; provides agents.x-k8s.io Sandbox CRD" "Internal RHOAI"
        router = softwareSystem "OpenShift Router" "Passthrough Route for gateway, edge Route for Dashboard" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "OpenShift 4.20+ API server (OVN-Kubernetes)" "External"
        oidc = softwareSystem "OIDC Provider" "Keycloak / Entra ID / Okta - user authentication and roles claim" "External"
        vault = softwareSystem "Vault / OpenBao" "Optional credential driver backend" "External"
        spire = softwareSystem "SPIRE" "Optional SPIFFE workload API for JWT-SVID provider token grants" "External"
        otlp = softwareSystem "OTLP Collector" "Optional trace export" "External"
        prometheus = softwareSystem "Prometheus" "Optional metrics scrape" "External"
        extApis = softwareSystem "Policy-approved External Endpoints" "Inference APIs and other services agents call" "External"
        siem = softwareSystem "SIEM" "Consumes OCSF security events (indirect)" "External"

        user -> cli "Manages sandboxes"
        user -> dashboard "Uses web UI" "HTTPS/443 OIDC PKCE"
        admin -> openshell "Installs and configures" "Helm / install.py"

        cli -> router "gRPC API calls" "gRPC/443 TLS passthrough, OIDC Bearer"
        router -> gateway "Forwards" "gRPC/8080 TLS"
        cli -> oidc "Login" "HTTPS/443 PKCE"
        dashboard -> gateway "Manages workspaces/sandboxes" "gRPC/8080 TLS, OIDC Bearer"

        gateway -> db "Persists state" "PostgreSQL/5432 TLS (sslmode)"
        gateway -> k8s "Creates Sandbox CRs, Secrets, NetworkPolicies, Services; TokenReview" "HTTPS/6443 SA token"
        gateway -> oidc "Validates user tokens (JWKS)" "HTTPS/443"
        gateway -> vault "Stores/resolves credentials (optional)" "HTTPS/8200 Kubernetes auth"
        gateway -> spire "Obtains JWT-SVIDs (optional)" "Unix socket"
        gateway -> otlp "Exports traces (optional)" "gRPC/4317"
        gateway -> sandbox "SSH sessions" "SSH/2222"
        prometheus -> gateway "Scrapes metrics" "HTTP(S)/9090"

        aso -> k8s "Reconciles Sandbox CRs into pods" "HTTPS/6443"
        k8s -> aso "Sandbox CR events"

        sandbox -> supervisor "Attaches, proxies egress" "gRPC/5500"
        supervisor -> gateway "Assignment/policy stream, OCSF events, IssueSandboxToken" "gRPC/8080 TLS, supervisor token / sandbox JWT"
        supervisor -> extApis "Proxied egress with injected credentials" "HTTPS/443 TLS 1.2+"
        supervisor -> siem "OCSF events" "JSONL file / logs"
        certgen -> gateway "Provisions TLS and JWT key Secrets"
    }

    views {
        systemContext openshell "SystemContext" {
            include *
            autoLayout
        }

        container openshell "Containers" {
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
            element "Database" {
                shape Cylinder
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
