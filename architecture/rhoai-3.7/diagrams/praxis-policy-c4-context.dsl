workspace "praxis-policy" "Praxis Policy Engine (PPE) embedded in the Praxis gateway (RHOAI 3.7)" {
    model {
        agent = person "AI Agent / MCP Client" "Calls MCP tools, prompts, resources and LLMs through the gateway"
        policyAuthor = person "Platform / Security Engineer" "Authors APL policy and selects Cargo features in the host build"

        praxis = softwareSystem "Praxis Gateway" "Agent/MCP gateway (praxis-proxy/praxis); hosts PPE in its policy filter and injects a pingora-backed HttpTransport" "Internal RHOAI" {
            policyFilter = container "policy filter" "Runs PPE request policy before forwarding and response policy before returning" "Rust (Praxis filter)"
            hostTransport = container "Pingora HttpTransport" "Host-injected outbound HTTP transport used by all PPE builtins" "Rust (pingora)"

            ppeFacade = container "praxis-policy (facade)" "Re-exports runtime; install_builtins; crypto_capability_report; optional http-hyper transport" "Rust library"
            ppeCore = container "praxis-policy-core" "PolicyEngine, executor, hooks, CMF model, secrets providers, crypto backend, audit seam" "Rust library"
            aplCore = container "praxis-policy-apl-core" "APL compiler and evaluator" "Rust library"
            aplCmf = container "praxis-policy-apl-cmf" "Maps CMF extensions to APL AttributeBag" "Rust library"
            aplRuntime = container "praxis-policy-apl-runtime" "Per-hook invokers, PDP router, decision cache, session store" "Rust library"
            orchestration = container "praxis-policy-orchestration" "Async concurrency primitives" "Rust library"
            builtins = container "praxis-policy-builtins" "Feature-gated identity, PDPs (Cedar, CEL, OPA, K8s SAR), delegators (OAuth, Vault), CIBA, Valkey, metadata, quota" "Rust library"
        }

        backend = softwareSystem "MCP Tool Backend" "Upstream tool server receiving delegated, audience-scoped tokens" "External"
        idp = softwareSystem "OIDC IdP" "Keycloak / RHBK, Auth0, Cognito, IBM Verify: JWKS, discovery, token exchange, introspection, CIBA" "External"
        k8s = softwareSystem "Kubernetes API Server" "TokenReview and SubjectAccessReview" "Platform"
        vault = softwareSystem "HashiCorp Vault" "KV v2 delegated credentials and secret references" "External"
        valkey = softwareSystem "Valkey" "Shared session taint and CIBA correlation state" "External"
        metadata = softwareSystem "Metadata Sources" "HTTP policy facts" "External"
        limitador = softwareSystem "Limitador" "Experimental quota / rate limiting" "External"

        agent -> praxis "Sends MCP JSON-RPC / HTTP requests" "HTTP(S), host-defined port"
        policyAuthor -> praxis "Supplies APL policy document" "YAML"
        praxis -> backend "Forwards allowed tool calls with delegated token" "HTTP(S)"

        agent -> policyFilter "MCP JSON-RPC" "HTTP(S)"
        policyFilter -> ppeFacade "Invokes PolicyEngine hooks" "In-process Rust API"
        policyFilter -> backend "Forwards via router/load_balancer" "HTTP(S)"
        ppeFacade -> ppeCore "Re-exports"
        ppeFacade -> builtins "install_builtins"
        ppeCore -> aplRuntime "Dispatches hooks"
        ppeCore -> orchestration "Uses"
        aplRuntime -> aplCore "Evaluates APL"
        aplRuntime -> aplCmf "Builds attributes"
        builtins -> hostTransport "Outbound HTTP via HttpTransport trait"

        hostTransport -> idp "JWKS, token exchange, introspection, CIBA" "HTTPS/443 TLS 1.2+"
        hostTransport -> k8s "TokenReview, SubjectAccessReview" "HTTPS/443 (6443)"
        hostTransport -> vault "KV v2 reads" "HTTPS/8200 TLS 1.2+"
        hostTransport -> metadata "Policy facts" "HTTPS/443 TLS 1.2+"
        hostTransport -> limitador "Quota checks (experimental)" "HTTP/8080"
        builtins -> valkey "Session taint, CIBA correlation" "rediss/6379 TLS"
    }

    views {
        systemContext praxis "SystemContext" {
            include *
            autoLayout
        }

        container praxis "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "Internal RHOAI" {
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
            element "Platform" {
                background #f5a623
            }
        }
    }
}
