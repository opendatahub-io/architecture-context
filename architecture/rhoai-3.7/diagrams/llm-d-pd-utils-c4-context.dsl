workspace {
    model {
        operator = person "Platform Engineer / SRE" "Runs diagnostics and fabric benchmarks against llm-d model-server pods"
        aiAgent = person "AI Agent" "Follows Agent Skills (SKILL.md) to patch deployments, run tests and interpret results"

        pdUtils = softwareSystem "llm-d-pd-utils" "Diagnostics and benchmarking tools for llm-d prefill/decode disaggregated vLLM deployments (out-of-band, not deployed by RHOAI)" {
            preflight = container "llm-d-preflight-checks.py" "Prints env and GPU/CPU/PCI topology before vllm serve; pause mode serves /health, /info, /exit on 8000/TCP (HTTP, no auth)" "Python 3 stdlib"
            runner = container "run-tests.sh / run-tests.py" "Unified runner: pod discovery, discovery/perftest/iperf3/NCCL/nixlbench tests, plots, preflight control" "Python CLI (uv, PEP 723)"
            testModules = container "Test modules" "run-tests-common, discovery, perftest, iperf3, nccl-rccl, nixlbench" "Python"
            skills = container "Agent Skills" "llm-d-preflight-checks and llm-d-networking-tests SKILL.md bundles" "Markdown"
            nixlImage = container "NIXL benchmark image" "Ubuntu 24.04 + CUDA 12.5.1, MOFED, gdrcopy, UCX v1.18.0, NIXL 0.1.1, benchmark.py (ZMQ PAIR 5555+N)" "Container image"
            benchDeploy = container "benchmark_deployment.sh + deployment/*.yaml" "Applies nixl client/server Pods (TCP or RoCE) and nixl-server NodePort 30002" "Bash / Kubernetes YAML"
        }

        k8sApi = softwareSystem "Kubernetes API" "kube-apiserver, 6443/TCP HTTPS" "External"
        modelServer = softwareSystem "llm-d Model Server" "vLLM pods (KServe LLMInferenceService in RHOAI)" "Internal RHOAI"
        epp = softwareSystem "llm-d Inference Scheduler / EPP" "InferencePool endpoint picker; may route to paused-but-Ready pods" "Internal RHOAI"
        llmdBenchmark = softwareSystem "llm-d-benchmark" "Automated benchmark harness; injects preflight via ConfigMap" "Internal RHOAI"
        nvOperators = softwareSystem "NVIDIA GPU / Network Operator" "nvidia.com/gpu, nvidia.com/roce_gdr, Multus multi-nic-network" "External"
        internet = softwareSystem "Package and source hosts" "github.com, content.mellanox.com, developer.nvidia.com, archive.ubuntu.com, PyPI" "External"
        ghcr = softwareSystem "ghcr.io/llm-d" "Container registry for the NIXL benchmark image" "External"

        operator -> runner "Runs networking tests and preflight control"
        operator -> benchDeploy "Runs NIXL benchmarks"
        aiAgent -> skills "Follows instructions"
        skills -> runner "Invokes"
        runner -> testModules "Uses"
        testModules -> k8sApi "kubectl get/exec/logs/debug" "HTTPS/6443, kubeconfig"
        k8sApi -> modelServer "Exec into pods; starts temporary test servers (18515+, 5201, 2379, 22)"
        runner -> preflight "--preflight-status/info/exit via kubectl exec curl localhost:8000" "HTTP"
        preflight -> modelServer "Runs in vLLM container before vllm serve (ConfigMap mount, &&)"
        modelServer -> epp "Paused pods report Ready via catch-all 200"
        llmdBenchmark -> preflight "Injects via ConfigMap llm-d-benchmark-preprocesses"
        benchDeploy -> k8sApi "oc apply / exec" "HTTPS/6443"
        benchDeploy -> nixlImage "Runs benchmark.py in client/server Pods"
        benchDeploy -> nvOperators "Requests GPU, RoCE GDR and Multus NICs"
        testModules -> internet "--install-deps downloads (from inside pods)" "HTTPS/443, HTTP/80"
        nixlImage -> internet "Build-time downloads, no checksum" "HTTPS/443"
        nixlImage -> ghcr "CI release push" "HTTPS/443"
    }

    views {
        systemContext pdUtils "SystemContext" {
            include *
            autoLayout
        }

        container pdUtils "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
