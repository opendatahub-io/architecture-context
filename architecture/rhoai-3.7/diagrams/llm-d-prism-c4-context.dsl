workspace "llm-d-prism" "Performance analysis for distributed inference systems" {
    model {
        engineer = person "AI Platform Engineer" "Explores, compares, submits, and reviews LLM inference benchmark results"
        admin = person "Prism Admin" "Reviews and publishes submitted benchmark runs"
        agent = softwareSystem "AI Agents / CI" "Submits results programmatically with the prism-results CLI, SKILL.md, and llms.txt" "Client"

        prism = softwareSystem "llm-d-prism" "Benchmark dashboard and Results Store for LLM inference performance data" {
            spa = container "React SPA" "Dashboards, Results Store UI, benchmark upload and validation" "React 19, Vite, Recharts" "Browser"
            express = container "Express BFF" "Serves the SPA, proxies GCS and GIQ with server ADC, serves curated dashboard data, rate-limits /api" "Node.js 26, Express 4, tsx"
            oauth = container "OAuth Router + IAM" "GitHub OAuth login/callback/refresh; resolves none/user/admin roles from org membership and prism-iam allowlists" "TypeScript module"
            results = container "Results Store API" "Submit, list, get, export, promote, review, and delete benchmark runs; GCS or S3 backend" "TypeScript, Zod, @google-cloud/storage, @aws-sdk/client-s3"
            agentTools = container "Agent Tooling Routes" "Serves SKILL.md, llms.txt, .well-known/agent.json, prism.mjs CLI bundle, install script" "TypeScript module"
            cli = container "prism-results CLI" "Client for /api/results distributed by the server" "Node.js ESM bundle (esbuild)" "Client"
        }

        cloudRun = softwareSystem "Google Cloud Run" "Hosts the container; edge TLS; optional IAM invoker / IAP" "External"
        gcs = softwareSystem "Google Cloud Storage" "Benchmark data (llm-d-benchmarks), Results Store, prism-iam allowlists" "External"
        s3 = softwareSystem "S3-compatible Store" "Alternative Results Store backend (AWS S3, IBM COS, MinIO, Ceph)" "External"
        giq = softwareSystem "GKE Recommender API" "GIQ benchmark profiles and cost data" "External"
        github = softwareSystem "GitHub" "OAuth 2.0 identity and org-role authorization" "External"
        drive = softwareSystem "Google Drive API" "Browser-side import of benchmark files" "External"
        harness = softwareSystem "llm-d Benchmark Harnesses" "Produce benchmark-report v0.2 results (llm-d-benchmark, inference-perf)" "llm-d"
        gha = softwareSystem "GitHub Actions" "Deploys from main and reconciles every 30 minutes via Workload Identity Federation" "External"

        engineer -> spa "Views dashboards, submits results" "HTTPS/443"
        admin -> spa "Reviews and publishes runs" "HTTPS/443"
        agent -> cli "Runs"
        cli -> results "Submits and queries runs" "HTTPS/443, X-Prism-Github-Token"
        harness -> agent "Produces benchmark reports" "benchmark-report v0.2"

        spa -> express "Calls /api/*" "HTTPS/443 to edge, HTTP/8080 in container"
        spa -> gcs "Reads public buckets directly" "HTTPS/443"
        spa -> s3 "Reads public S3 buckets directly" "HTTPS/443"
        spa -> drive "Imports Drive folders" "HTTPS/443, API key"
        express -> oauth "Routes /api/auth/github/*"
        express -> results "Routes /api/results*"
        express -> agentTools "Routes agent tooling"
        results -> oauth "Authorizes callers"
        oauth -> github "Token exchange, identity, org membership" "HTTPS/443"
        oauth -> gcs "Reads prism-iam allowlists" "HTTPS/443, ADC"
        results -> gcs "Stores runs (GCS mode)" "HTTPS/443, ADC"
        results -> s3 "Stores runs (S3 mode)" "HTTPS/443, AWS SigV4"
        express -> gcs "GCS proxy and curated dashboards" "HTTPS/443, ADC"
        express -> giq "Unauthenticated GIQ proxy" "HTTPS/443, server ADC"

        prism -> cloudRun "Runs on"
        gha -> cloudRun "Deploys" "WIF"
    }

    views {
        systemContext prism "SystemContext" {
            include *
            autoLayout
        }

        container prism "Containers" {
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
            element "Browser" {
                shape WebBrowser
                background #9b59b6
            }
            element "Client" {
                background #9b59b6
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "llm-d" {
                background #7ed321
            }
        }
    }
}
