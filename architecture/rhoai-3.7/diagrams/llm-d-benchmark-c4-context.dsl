workspace "llm-d-benchmark" "Benchmarking and reproducibility toolkit for the llm-d inference stack" {
    model {
        user = person "Performance Engineer / CI" "Runs llmdbenchmark to stand up, benchmark, and tear down llm-d stacks"

        llmdBenchmark = softwareSystem "llm-d-benchmark" "Declarative CLI and container images for llm-d benchmarking" {
            cli = container "llmdbenchmark CLI" "Lifecycle orchestrator: plan, standup, smoketest, run, experiment, update, teardown, results" "Python 3.14 / Jinja2"
            harness = container "Harness Launcher Pod" "Ephemeral load generator running inference-perf, vllm-benchmark, guidellm, inferencemax, aiperf, lm-eval" "Bash + Python container"
            dataAccess = container "Data-access Pod" "Keep-alive rsync daemon serving read-only /requests from workload PVC" "rsync 20873/TCP"
            discovery = container "llm_d_stack_discovery" "Read-only discovery of the stack behind an endpoint URL" "Python 3.11 CLI"
            report = container "llmd-benchmark-report" "Benchmark Report schema v0.2 and converters" "Python library"
            resultsStore = container "Results Store" "Git-like push/pull of runs to gs:// remotes" "Python subsystem"
            telemetry = container "Telemetry" "Async HTTP POST of run metadata" "Python subsystem"
            pvc = container "Workload PVC" "Shared results storage within namespace" "PersistentVolumeClaim" "Database"
        }

        k8s = softwareSystem "Kubernetes / OpenShift API" "Cluster control plane" "Internal Platform"
        llmdStack = softwareSystem "llm-d Serving Stack" "Gateway, llm-d-router EPP / InferencePool, llm-d-modelservice, vLLM" "Internal Platform"
        autoscale = softwareSystem "KEDA / WVA / Prometheus / Thanos" "Autoscaling and metrics" "Internal Platform"
        fma = softwareSystem "Fast Model Actuation" "fma.llm-d.ai InferenceServerConfigs" "Internal Platform"
        gatewayProv = softwareSystem "Gateway Providers" "Istio / agentgateway (Gateway API)" "External"
        hf = softwareSystem "Hugging Face Hub" "Models, tokenizers, datasets" "External"
        gcs = softwareSystem "Google Cloud Storage / S3" "Results storage" "External"
        prism = softwareSystem "llm-d Prism" "Result visualization and GCS read proxy (prism.llm-d.ai)" "External"
        telemetryRecv = softwareSystem "Telemetry Receiver" "HTTP receiver for run metadata" "External"
        chartRepos = softwareSystem "Helm Chart Repos / GitHub" "llm-d-incubation.github.io, ghcr.io, cr.agentgateway.dev, raw.githubusercontent.com" "External"

        user -> cli "Runs CLI commands"
        cli -> k8s "Applies manifests, Helm releases, kubectl cp" "HTTPS/6443 kubeconfig"
        cli -> chartRepos "Fetches charts and CRDs" "HTTPS/443"
        cli -> hf "Gated-model access check" "HTTPS/443 HF_TOKEN"
        cli -> dataAccess "Copies results" "kubectl cp via API exec"
        cli -> resultsStore "Publishes / pulls runs"
        cli -> telemetry "Sends run metadata"
        resultsStore -> gcs "Push / pull" "HTTPS/443 Google ADC"
        resultsStore -> prism "Read-only fallback" "HTTPS/443"
        telemetry -> telemetryRecv "POST run metadata" "HTTPS/443 Bearer OIDC"
        harness -> llmdStack "OpenAI-compatible load and /metrics scraping" "HTTP/80 or 8000"
        harness -> k8s "Reads pods, deployments, HPAs; manages Jobs" "HTTPS/6443 SA token"
        harness -> hf "Tokenizers and datasets" "HTTPS/443 HF_TOKEN"
        harness -> gcs "Optional results upload" "HTTPS/443"
        harness -> pvc "Writes results"
        harness -> report "Generates Benchmark Report"
        dataAccess -> pvc "Serves read-only /requests"
        discovery -> k8s "Traces Service/Route/Gateway to InferencePool, EPP, vLLM" "HTTPS/6443"
        discovery -> report "Emits report fragment"
        cli -> llmdStack "Deploys via Helm"
        cli -> gatewayProv "Installs via helmfile"
        cli -> autoscale "Creates ScaledObjects, PodMonitors, Thanos RBAC"
        cli -> fma "Reads CRs, patches Deployments"
    }

    views {
        systemContext llmdBenchmark "SystemContext" {
            include *
            autoLayout
        }

        container llmdBenchmark "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal Platform" {
                background #7ed321
            }
            element "Database" {
                shape Cylinder
            }
        }
    }
}
