workspace "MLServer (RHOAI 3.7)" "C4 model for the RHOAI MLServer KServe runtime" {
    model {
        user = person "Data Scientist / Application" "Sends V2 / Open Inference Protocol requests to a deployed model"
        admin = person "Platform Admin" "Deploys models via odh-dashboard using the MLServer ServingRuntime"

        mlserver = softwareSystem "MLServer" "Seldon MLServer (1.7.1+rhaiv.11) serving sklearn, XGBoost, LightGBM and ONNX models over KServe V2 REST/gRPC. Shipped as odh-mlserver-rhel9 and odh-mlserver-cuda-rhel9." {
            cli = container "mlserver CLI" "Container entrypoint: mlserver start /mnt/models" "Python 3.12"
            rest = container "REST Server" "V2 inference, health, metadata, repository and /v2/runtimes routes on 8080/TCP (no TLS, no in-process auth)" "FastAPI on uvicorn"
            grpc = container "gRPC Server" "GRPCInferenceService + ModelRepositoryService on 8081/TCP insecure port (not advertised by RHOAI templates)" "grpc.aio"
            metrics = container "Metrics Server" "Prometheus /metrics on 8082/TCP" "FastAPI on uvicorn"
            dataplane = container "DataPlane / Model Registry" "Protocol-independent request handling and model lifecycle" "Python"
            policy = container "Trusted Runtime Policy" "Enforces image-baked allowlist (/etc/mlserver/trusted-runtimes.json), bans custom envs and wildcard CORS in PRODUCTION mode" "Python (RHOAI addition)"
            pool = container "Parallel Inference Pool" "Out-of-process inference workers with optional adaptive batching" "Python multiprocessing"
            runtimes = container "Runtime Packages" "mlserver-sklearn, -xgboost, -lightgbm, -onnx (CUDA image: onnx only)" "Python"
            kafkaSrv = container "Kafka Server" "Optional inference over Kafka topics (disabled by default)" "aiokafka"
        }

        kserve = softwareSystem "KServe" "Reconciles InferenceServices, creates predictor pods/Services, runs storage-initializer" "Internal ODH"
        omc = softwareSystem "odh-model-controller" "Ships MLServer Templates and ClusterServingRuntimes" "Internal ODH"
        dashboard = softwareSystem "odh-dashboard" "Lists MLServer ServingRuntime for KServe; sets modelClass label" "Internal ODH"
        gateway = softwareSystem "RHOAI Gateway / Route" "External exposure and TLS termination for InferenceServices" "Internal ODH"
        krp = softwareSystem "kube-rbac-proxy" "Optional sidecar for token auth in front of 8080" "Internal ODH"
        prometheus = softwareSystem "Prometheus (RHOAI monitoring)" "Scrapes runtime metrics" "Internal ODH"
        storage = softwareSystem "Model Storage" "S3 / PVC / OCI modelcar holding model artifacts" "External"
        kafka = softwareSystem "Kafka Brokers" "Optional async inference transport" "External"
        otel = softwareSystem "OpenTelemetry Collector" "Optional OTLP gRPC tracing backend" "External"
        aipcc = softwareSystem "AIPCC Base Images / RHEL AI PyPI" "Base OS, Python, CUDA, hashed wheels" "Build"
        konflux = softwareSystem "Konflux" "Hermetic multi-arch image builds" "Build"

        admin -> dashboard "Deploys model with MLServer runtime"
        dashboard -> omc "Uses Templates from"
        dashboard -> kserve "Creates InferenceService"
        omc -> kserve "Registers ServingRuntimes / ClusterServingRuntimes"
        kserve -> mlserver "Deploys predictor pod, mounts /mnt/models"
        kserve -> storage "storage-initializer downloads models" "HTTPS/443"
        user -> gateway "Inference requests" "HTTPS/443 TLS, Bearer token"
        gateway -> krp "Forwards (when auth enabled)" "HTTPS"
        krp -> rest "Proxies authenticated requests" "HTTP/8080"
        gateway -> rest "Forwards via predictor Service (auth disabled)" "HTTP/80->8080"
        prometheus -> metrics "Scrapes /metrics" "HTTP/8082"
        kafkaSrv -> kafka "Consumes/produces (optional)" "Kafka/9092 plaintext"
        mlserver -> otel "Exports traces (optional)" "OTLP gRPC/4317"
        konflux -> mlserver "Builds image"
        mlserver -> aipcc "Built on"

        cli -> rest "Starts"
        cli -> grpc "Starts"
        cli -> metrics "Starts"
        cli -> kafkaSrv "Starts if kafka_enabled"
        rest -> dataplane "Dispatches requests"
        grpc -> dataplane "Dispatches requests"
        kafkaSrv -> dataplane "Dispatches requests"
        dataplane -> policy "Validates model implementation"
        dataplane -> pool "Runs inference"
        pool -> runtimes "Invokes MLModel.predict"
        pool -> metrics "Reports worker metrics"
    }

    views {
        systemContext mlserver "SystemContext" {
            include *
            autoLayout
        }

        container mlserver "Containers" {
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
            element "Internal ODH" {
                background #7ed321
            }
            element "Build" {
                background #f5a623
            }
        }
    }
}
