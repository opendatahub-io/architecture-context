workspace "guardrails-regex-detector" "RHOAI 3.7 - regex/PII detector for FMS Guardrails" {
    model {
        user = person "LLM Application User" "Sends prompts to guarded LLM applications"

        orchestrator = softwareSystem "FMS Guardrails Orchestrator" "Fans LLM input/output text out to detectors" "Internal RHOAI"
        trustyai = softwareSystem "TrustyAI Service Operator" "Reconciles GuardrailsOrchestrator CR; expected to deploy built-in detectors (inferred)" "Internal RHOAI"
        kubelet = softwareSystem "Kubelet" "Runs health probes" "External"
        logging = softwareSystem "Log Aggregation" "Collects container stdout logs" "External"

        regexDetector = softwareSystem "guardrails-regex-detector" "Stateless Rust/Axum HTTP service detecting PII and custom regex matches (FMS detector text/contents API)" {
            service = container "regex-detector" "HTTP listener on 0.0.0.0:8080; routes /health and /api/v1/text/contents; TraceLayer logging" "Rust, Axum 0.7, Tokio"
            detectors = container "detectors module" "Built-in email/SSN/credit-card patterns and per-request custom regex compilation" "Rust, regex 1.11"
            service -> detectors "Invokes detection per content x pattern"
        }

        user -> orchestrator "Sends LLM text" "HTTP(S), deployer-defined"
        orchestrator -> service "POST /api/v1/text/contents" "HTTP/8080, no TLS, no auth"
        kubelet -> service "GET /health" "HTTP/8080"
        trustyai -> regexDetector "Deploys image (inferred)"
        service -> logging "Writes logs incl. full request payload at INFO" "stdout"
    }

    views {
        systemContext regexDetector "SystemContext" {
            include *
            autoLayout
        }

        container regexDetector "Containers" {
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
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Person" {
                shape person
            }
        }
    }
}
