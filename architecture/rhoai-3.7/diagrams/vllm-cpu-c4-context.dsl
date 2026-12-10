workspace "vllm-cpu" "C4 model for the RHOAI 3.7 odh-vllm-cpu runtime image (IBM Power / Z)" {
    model {
        user = person "Data Scientist" "Deploys LLMs on IBM Power / Z through KServe InferenceServices"
        client = person "API Client" "Calls OpenAI-compatible inference endpoints"

        vllmCpu = softwareSystem "vllm-cpu" "IBM-maintained vLLM fork; CPU-only inference server image for ppc64le and s390x (Tech Preview)" {
            apiServer = container "OpenAI-compatible API Server" "vllm.entrypoints.openai.api_server; OpenAI, Anthropic, SageMaker and vLLM-native APIs on 8000/TCP; optional API key for /v1, /v2, /inference" "Python, FastAPI/uvicorn"
            engine = container "vLLM V1 Engine" "Model loading, scheduling, KV/prefix cache and token generation on CPU (VSX / VXE kernels)" "Python + native CPU kernels"
            cli = container "vllm CLI" "vllm serve / bench console script in /opt/vllm/bin" "Python"
            dpSupervisor = container "DP Supervisor" "Aggregated health on 9256/TCP; multi-port external-LB data-parallel mode only" "Python"
            buildScripts = container "Konflux Build" "Dockerfile.konflux.cpu + build_vllm_ppc64le.sh / build_vllm_s390x.sh; non-hermetic" "Dockerfile, shell"
        }

        kserve = softwareSystem "KServe" "Creates predictor Deployment, Service and ingress for the runtime" "Internal RHOAI"
        odhModelController = softwareSystem "odh-model-controller" "Owns vllm-cpu-runtime-template ServingRuntime (Power/Z)" "Internal RHOAI"
        gateway = softwareSystem "RHOAI Gateway / Auth" "Gateway/Route with Authorino or kube-rbac-proxy" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus" "User-workload monitoring" "Internal RHOAI"
        konfluxCentral = softwareSystem "konflux-central" "Tekton multi-arch pipeline definitions" "Internal RHOAI"
        rhoaiIndex = softwareSystem "RHOAI PyPI Index" "packages.redhat.com rhoai/3.5-EA2/cpu-ubi9 (ppc64le build-time)" "Internal RHOAI"

        hfHub = softwareSystem "Hugging Face Hub" "Model weights and tokenizers" "External"
        s3 = softwareSystem "S3-compatible Storage" "Tensorizer model loading" "External"
        otlp = softwareSystem "OTLP Collector" "Optional tracing backend" "External"
        buildSources = softwareSystem "Build-time Sources" "pypi.org, IBM DevPI, download.pytorch.org, github.com, sh.rustup.rs, EPEL" "External"
        quay = softwareSystem "quay.io/rhoai" "odh-vllm-cpu-rhel10 image registry" "External"

        user -> kserve "Creates InferenceService" "kubectl / Dashboard"
        client -> gateway "Sends inference requests" "HTTPS/443 TLS 1.2+"
        gateway -> apiServer "Forwards authenticated requests" "HTTP/8000"
        kserve -> odhModelController "Uses ServingRuntime template"
        odhModelController -> vllmCpu "References image"
        kserve -> vllmCpu "Deploys predictor pod"
        apiServer -> engine "Submits requests" "ZMQ / multiprocessing IPC"
        dpSupervisor -> apiServer "Aggregates health" "HTTP"
        cli -> apiServer "Launches (vllm serve)"
        engine -> hfHub "Downloads models" "HTTPS/443"
        engine -> s3 "Loads tensorized models" "HTTPS/443"
        apiServer -> otlp "Exports traces (optional)" "OTLP 4317/4318"
        prometheus -> apiServer "Scrapes /metrics" "HTTP/8000"
        buildScripts -> konfluxCentral "Pipeline definitions synced from"
        buildScripts -> buildSources "Fetches packages and sources" "HTTPS/443, unsafe-best-match"
        buildScripts -> rhoaiIndex "Fetches torchaudio, llvmlite, xgrammar" "HTTPS/443"
        buildScripts -> quay "Pushes multi-arch image" "HTTPS/443"
    }

    views {
        systemContext vllmCpu "SystemContext" {
            include *
            autoLayout
        }

        container vllmCpu "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #6aa8f0
                color #ffffff
            }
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
