workspace {
    model {
        user = person "OpenShell User" "Platform admin or workspace member managing workspaces, sandboxes, policies and providers"

        dashboard = softwareSystem "OpenShell Dashboard" "Web admin UI for one OpenShell gateway; stateless BFF relaying the user's bearer token over gRPC" {
            proxy = container "oauth2-proxy" "OIDC sign-in, session cookie, token refresh; forwards access token to BFF. Only path into the pod" "oauth2-proxy v7.15.2, 4180/TCP"
            bff = container "BFF Server" "REST API under /api/v1; translates each call to a gateway gRPC call; no auth validation (ADR 0002)" "Go, chi, 127.0.0.1:8080/TCP"
            spa = container "Frontend SPA" "Admin UI served from /srv/static with index.html fallback" "React, TypeScript, PatternFly 6"
            sdk = container "OpenShell SDK Client" "Main gRPC client for gateway operations" "sdk-go v0.1.9"
            raw = container "Raw gRPC Client" "Direct RPCs for SDK gaps: chunked stdin upload, provider key names, provider profiles" "google.golang.org/grpc"
        }

        gateway = softwareSystem "OpenShell Gateway" "Agent sandboxing platform API; validates JWTs and enforces roles and workspace membership" "Internal RHOAI"
        oidc = softwareSystem "OIDC Provider" "Issues tokens trusted by oauth2-proxy and the gateway (e.g. Keycloak)" "External"
        ingress = softwareSystem "OpenShift Router / Gateway API" "External HTTPS access via Route or HTTPRoute" "External"
        operator = softwareSystem "RHOAI Operator / Manifests" "Deploys the Konflux-built image (not defined in this repo)" "Internal RHOAI"

        user -> ingress "Uses UI" "HTTPS/443"
        ingress -> proxy "Forwards" "HTTP/4180 (HTTPS for reencrypt)"
        proxy -> oidc "Sign-in, token exchange and refresh" "HTTPS/443"
        proxy -> bff "Forwards request with x-forwarded-access-token" "HTTP/8080 loopback"
        bff -> spa "Serves"
        bff -> sdk "Uses"
        bff -> raw "Uses"
        sdk -> gateway "Workspace, sandbox, policy, provider, exec RPCs" "gRPC/8080 TLS 1.2+, Bearer JWT"
        raw -> gateway "ExecSandboxInteractive, provider and profile RPCs" "gRPC/8080 TLS 1.2+, Bearer JWT"
        gateway -> oidc "Validates JWT via JWKS"
        operator -> dashboard "Deploys"
    }

    views {
        systemContext dashboard "SystemContext" {
            include *
            autoLayout
        }

        container dashboard "Containers" {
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
        }
    }
}
