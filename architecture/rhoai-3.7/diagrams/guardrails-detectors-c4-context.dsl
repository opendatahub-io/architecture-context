workspace "guardrails-detectors" "C4 context for the RHOAI 3.7 guardrails-detectors component" {
    model {
        dataScientist = person "Data Scientist / AI Engineer" "Deploys detector InferenceServices and configures guardrails"
        operator = person "Platform Operator" "Supplies custom_detectors.py and deploys the built-in detector"

        guardrailsDetectors = softwareSystem "guardrails-detectors" "FastAPI detector microservices implementing the FMS Detector API (/api/v1/text/contents)" {
            hfDetector = container "Hugging Face detector" "KServe ServingRuntime model server for HF classifiers and Granite Guardian; 8000/TCP HTTP; image odh-guardrails-detector-huggingface-runtime-rhel9 (RHOAI-shipped)" "Python 3.12, FastAPI, PyTorch, transformers"
            builtInDetector = container "Built-in detector" "Regex PII, JSON/YAML/XML schema validation and operator-supplied custom Python detectors; 8080/TCP HTTP" "Python 3.12, FastAPI"
            llmJudgeDetector = container "LLM Judge detector" "LLM-as-judge scoring via vllm-judge; 8000/TCP HTTP (upstream only)" "Python 3.12, FastAPI, vllm-judge"
            commonBase = container "Common base" "DetectorBaseAPI, Detector API schemas, Prometheus counters, /health" "Python library"
        }

        orchestrator = softwareSystem "FMS Guardrails Orchestrator" "Calls detectors on LLM input/output (trustyai-service-operator GuardrailsOrchestrator)" "Internal RHOAI"
        kserve = softwareSystem "KServe" "Hosts detector ServingRuntimes/InferenceServices; storage initializer fills /mnt/models" "Internal RHOAI"
        odhModelController = softwareSystem "odh-model-controller" "Ships guardrails-detector-huggingface-serving-template; handles enable-auth" "Internal RHOAI"
        rhodsOperator = softwareSystem "rhods-operator" "Pins the HF runtime image digest (operator-nudging.yaml)" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "Lists runtimes via opendatahub.io/dashboard labels" "Internal RHOAI"
        vllm = softwareSystem "vLLM / OpenAI-compatible LLM" "Judge LLM backend (VLLM_BASE_URL)" "Internal RHOAI"
        modelStorage = softwareSystem "Model storage" "S3 / PVC / OCI model source (demo: MinIO 9000/TCP)" "External"
        prometheus = softwareSystem "Prometheus / User Workload Monitoring" "Scrapes trustyai_guardrails_* metrics" "External"
        aipcc = softwareSystem "AIPCC base images" "CPU/CUDA torch 2.13 RHEL 9.8 bases" "External"

        dataScientist -> odhModelController "Instantiates HF detector serving template"
        dataScientist -> kserve "Creates detector InferenceService"
        operator -> builtInDetector "Mounts custom_detectors.py (trusted code only)"
        orchestrator -> hfDetector "POST /api/v1/text/contents" "HTTP/8000 (Bearer token if enable-auth)"
        orchestrator -> builtInDetector "POST /api/v1/text/contents" "HTTP/8080 (no auth)"
        orchestrator -> llmJudgeDetector "POST /api/v1/text/contents, /generation" "HTTP/8000 (detector-id header)"
        llmJudgeDetector -> vllm "OpenAI-compatible judge requests" "HTTP(S), no credentials"
        kserve -> hfDetector "Hosts and scales; mounts model at /mnt/models"
        kserve -> modelStorage "Storage initializer downloads model" "S3 HTTP/9000 (demo)"
        odhModelController -> kserve "Provides ServingRuntime template"
        rhodsOperator -> hfDetector "Nudges image digest"
        dashboard -> kserve "Displays detector runtimes"
        prometheus -> hfDetector "Scrapes /metrics" "HTTP/8000"
        prometheus -> builtInDetector "Scrapes /metrics" "HTTP/8080"
        hfDetector -> commonBase "Extends"
        builtInDetector -> commonBase "Extends"
        llmJudgeDetector -> commonBase "Extends"
        hfDetector -> aipcc "Built on"
        builtInDetector -> aipcc "Built on"
    }

    views {
        systemContext guardrailsDetectors "SystemContext" {
            include *
            autoLayout
        }

        container guardrailsDetectors "Containers" {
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
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
        }
    }
}
