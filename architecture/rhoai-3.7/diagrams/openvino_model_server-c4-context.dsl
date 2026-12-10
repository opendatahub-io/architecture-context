workspace "OpenVINO Model Server (RHOAI 3.7)" "C4 context for the OVMS serving runtime image" {
    model {
        dataScientist = person "Data Scientist" "Deploys OpenVINO/ONNX/TF/generative models as InferenceServices"
        appClient = person "Inference Client" "Calls KServe v2, TFS v1 or OpenAI-compatible v3 APIs"

        ovms = softwareSystem "OpenVINO Model Server" "High-performance C++ inference server, shipped as quay.io/rhoai/odh-openvino-model-server-rhel9 (OVMS 2026.4.0 RPM)" {
            grpcServer = container "gRPC Server" "TFS PredictionService/ModelService and KServe v2 GRPCInferenceService. Port 8001, plaintext, no auth" "C++ / gRPC"
            restServer = container "REST Server" "TFS /v1, KServe /v2, OpenAI /v3, /metrics. Port 8888, plain HTTP. Optional Bearer API key on /v3" "C++ / Drogon"
            modelManager = container "Model Manager" "Loads and versions models from config.json, polls repositories for changes" "C++"
            mediapipe = container "MediaPipe Graphs and DAG Pipelines" "LLM, VLM, embeddings, rerank, image generation, TTS/STT pipelines" "C++ / MediaPipe"
            pyNodes = container "Python Custom Nodes" "pyovms nodes inside MediaPipe graphs" "Python 3.12"
            filesystem = container "Model Filesystem Backends" "Local, S3, GCS and Azure Blob repositories" "C++ / cloud SDKs"
            pullModule = container "Pull Module" "--pull / --source_model download from Hugging Face" "C++ / libgit2 / libcurl"
            openvino = container "OpenVINO Runtime + GenAI" "Inference engine, GenAI pipelines and tokenizers (el9ai RPMs)" "C++ native libraries"
        }

        kserve = softwareSystem "KServe" "Deploys OVMS predictor pods from ServingRuntime/InferenceService and runs the storage initializer" "Internal RHOAI"
        odhModelController = softwareSystem "odh-model-controller" "Owns the kserve-ovms ServingRuntime template and creates Routes" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "Discovers the OVMS runtime through annotations and creates InferenceServices" "Internal RHOAI"
        gateway = softwareSystem "Platform Route / Gateway" "Terminates TLS (443) and applies optional auth" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus / User Workload Monitoring" "Scrapes /metrics" "Internal RHOAI"
        konflux = softwareSystem "Konflux (konflux-central pipelines)" "Hermetic image build with Hermeto prefetch" "Internal RHOAI"
        aipccBase = softwareSystem "AIPCC cpu-el9.8 base image" "RHEL 9.8 + Python 3.12 base, plus AIPCC PyPI index" "External"

        s3 = softwareSystem "S3 / S3-compatible storage" "Model repository" "External"
        gcs = softwareSystem "Google Cloud Storage" "Model repository" "External"
        azure = softwareSystem "Azure Blob Storage" "Model repository" "External"
        hf = softwareSystem "Hugging Face Hub" "Model source for --pull" "External"
        media = softwareSystem "External media URLs" "Image/audio inputs for VLM/STT" "External"

        # Relationships - users
        dataScientist -> dashboard "Selects OVMS runtime and deploys a model"
        appClient -> gateway "Sends inference requests" "HTTPS/443"
        dashboard -> kserve "Creates InferenceService"
        odhModelController -> kserve "Provides kserve-ovms ServingRuntime template"
        kserve -> ovms "Creates predictor Deployment/Service, populates /mnt/models"
        gateway -> restServer "Forwards REST traffic" "HTTP/8888"
        prometheus -> restServer "Scrapes /metrics" "HTTP/8888"
        konflux -> ovms "Builds image from el9ai RPMs + hashed wheels"
        ovms -> aipccBase "Based on"

        # Internal
        restServer -> modelManager "Routes v1/v2 requests"
        restServer -> mediapipe "Routes v3 generative requests"
        grpcServer -> modelManager "Routes gRPC inference"
        mediapipe -> pyNodes "Executes Python nodes"
        mediapipe -> openvino "Runs GenAI pipelines"
        modelManager -> openvino "Compiles and infers models"
        modelManager -> filesystem "Reads model repositories"
        modelManager -> pullModule "Downloads models"

        # Egress
        filesystem -> s3 "Direct s3:// loading" "HTTPS/443, HTTP with S3_ENDPOINT override"
        filesystem -> gcs "Direct gs:// loading" "HTTPS/443"
        filesystem -> azure "Direct az:// loading" "HTTPS/443"
        pullModule -> hf "Model download with HF_TOKEN" "HTTPS/443"
        mediapipe -> media "Fetches media inputs (allowlisted)" "HTTPS/443"
    }

    views {
        systemContext ovms "SystemContext" {
            include *
            autoLayout
        }

        container ovms "Containers" {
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
                background #6aa8ea
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
        }
    }
}
