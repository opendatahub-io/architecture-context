workspace {
    model {
        client = person "Downstream Client" "Sends HTTP/gRPC/TCP traffic through the proxy"
        deployer = person "Deployer / Operator" "Authors YAML config and mounts TLS material"

        praxis = softwareSystem "Praxis" "Secure-by-default, filter-pipeline-driven HTTP/TCP proxy framework and server (Rust, Pingora fork)" {
            server = container "praxis (binary)" "Proxy server entry point: loads config, installs crypto provider, starts listeners and watchers" "Rust, crates/server"
            core = container "praxis-proxy-core" "Config model/validation, insecure_options gates, lifecycle, KV store, health" "Rust library"
            filter = container "praxis-proxy-filter" "Pipeline engine and ~40 HTTP/TCP filters (router, LB, policy, ACL, rate limit...)" "Rust library"
            protocol = container "praxis-proxy-protocol" "HTTP/1.1, HTTP/2, WS, gRPC, TCP adapters; admin and health listeners" "Rust library"
            tls = container "praxis-proxy-tls" "SNI, mTLS, SPIFFE, OpenSSL rustls provider, cert hot-reload" "Rust library"
        }

        upstreams = softwareSystem "Upstream clusters" "Configured proxy targets (model servers, services)" "External"
        prometheus = softwareSystem "Prometheus / Kubelet" "Scrapes metrics and probes health" "External"
        otlp = softwareSystem "OpenTelemetry Collector" "Receives trace export (feature otel)" "External"
        policyBackends = softwareSystem "Vault / Valkey / OAuth IdP" "Policy engine identity, secret and rate-limit backends" "External"
        policy = softwareSystem "praxis-policy (PPE)" "Policy engine embedded by the policy filter" "Internal Praxis"
        pingora = softwareSystem "Pingora fork" "quixotic-plecostomus-* network backend" "Internal Praxis"
        praxisAi = softwareSystem "praxis-ai" "AI gateway built on Praxis crates and image" "Internal Praxis"
        openssl = softwareSystem "System OpenSSL" "libcrypto.so.3 (FIPS provider on UBI9)" "External"

        client -> server "Proxied requests" "HTTP/HTTPS 8080/TCP"
        deployer -> server "Provides config.yaml and PEM files" "File mount"
        server -> core "Uses"
        server -> protocol "Uses"
        server -> tls "Uses"
        protocol -> filter "Invokes pipeline"
        filter -> core "Uses"
        filter -> policy "Embeds (optional)"
        protocol -> pingora "Default backend"
        tls -> openssl "Crypto via rustls-openssl" "Dynamic link"
        server -> upstreams "Forwards traffic" "HTTP/1.1, HTTP/2, gRPC, WS, TCP; optional TLS/mTLS"
        prometheus -> server "Scrapes /metrics, /healthy, /ready" "HTTP 9902/TCP"
        server -> otlp "Exports traces" "gRPC/HTTP 4317"
        server -> policyBackends "Policy lookups" "HTTPS / Redis"
        praxisAi -> praxis "Builds on"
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
            element "External" {
                background #999999
            }
            element "Internal Praxis" {
                background #7ed321
            }
        }
    }
}
