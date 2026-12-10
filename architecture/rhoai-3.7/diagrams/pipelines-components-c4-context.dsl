workspace "pipelines-components (RHOAI 3.7)" {
    model {
        user = person "Data Scientist" "Runs managed AutoML/AutoRAG pipelines and deploys generated agents"
        client = person "Agent Client" "Calls the user-deployed agentic-rag starter kit"

        pc = softwareSystem "pipelines-components" "Library of reusable KFP components and pipelines plus init and runtime images" {
            lib = container "kfp-components" "KFP v2 components and pipelines (data processing, training, evaluation, deployment)" "Python wheel 1.11.0"
            gen = container "generate_managed_pipelines" "Compiles managed: true pipelines and writes managed-pipelines.json at image build" "Python script"
            init = container "odh-pipelines-components" "Init container that stages managed pipelines into /config/managed-pipelines; recompiles on RELATED_IMAGE_*" "UBI9 python-312 image"
            automl = container "odh-automl" "Runtime for AutoGluon tabular/time-series steps" "AIPCC cpu-torch2.13 image"
            autorag = container "odh-autorag" "Runtime for AutoRAG and document indexing steps with Docling/Whisper models" "AIPCC cpu-torch2.15 image"
            autoragInf = container "odh-autorag-inference" "Placeholder image for AutoRAG agent inference" "AIPCC cpu-torch2.13 image"
            kit = container "agentic-rag starter kit" "Generated FastAPI app; POST /v1/responses with TokenReview auth" "Python FastAPI template"

            gen -> lib "Compiles managed pipelines from"
            init -> gen "Uses output of"
            automl -> lib "Installs"
            autorag -> lib "Installs"
            autoragInf -> lib "Installs"
            autorag -> kit "Generates"
        }

        dspo = softwareSystem "Data Science Pipelines Operator" "Deploys KFP per DSPA; injects RELATED_IMAGE_*" "Internal RHOAI"
        kfp = softwareSystem "Kubeflow Pipelines" "KFP API server and launcher that run pipeline steps" "Internal RHOAI"
        mlflow = softwareSystem "MLflow" "Experiment tracking" "Internal RHOAI"
        maas = softwareSystem "MaaS" "OpenAI-compatible LLM and embedding inference" "Internal RHOAI"
        kserve = softwareSystem "KServe" "InferenceService / ServingRuntime" "Internal RHOAI"
        trainer = softwareSystem "Kubeflow Trainer" "TrainJob fine-tuning" "Internal RHOAI"
        modelRegistry = softwareSystem "Kubeflow Model Registry" "Model registration" "Internal RHOAI"
        evalhub = softwareSystem "EvalHub" "Evaluation jobs" "Internal RHOAI"
        openshell = softwareSystem "OpenShell" "Sandbox runtime and gateway for the starter kit" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "kube-apiserver, TokenReview" "External"
        s3 = softwareSystem "S3-compatible storage" "Training data and documents" "External"
        vdb = softwareSystem "Vector DB" "Milvus / PGVector / Neo4j" "External"
        hf = softwareSystem "Hugging Face Hub" "Datasets and models" "External"
        pypi = softwareSystem "RHEL AI PyPI" "packages.redhat.com build-time index" "External"

        user -> kfp "Creates pipeline runs"
        user -> openshell "Deploys generated starter kit"
        client -> kit "POST /v1/responses" "HTTPS/443 via gateway, Bearer/X-Api-Key"

        dspo -> init "Runs as init container, injects RELATED_IMAGE_*"
        init -> kfp "Stages managed pipelines" "Shared volume"
        kfp -> automl "Runs step pods"
        kfp -> autorag "Runs step pods"

        automl -> s3 "Reads training data" "HTTPS/443, AWS keys"
        automl -> mlflow "Tracks runs" "HTTPS/443, SA token"
        autorag -> s3 "Reads documents/test data" "HTTPS/443, AWS keys"
        autorag -> maas "LLM + embeddings" "HTTPS/443, MAAS_API_KEY"
        autorag -> vdb "Indexes and retrieves" "gRPC/PostgreSQL/Bolt, optional TLS"
        autorag -> mlflow "Tracks runs" "HTTPS/443, SA token"

        lib -> k8s "Creates KServe CRs and TrainJobs" "HTTPS/443, in-cluster CA"
        lib -> kserve "Deploys embedding/speculative/eval models"
        lib -> trainer "Submits fine-tuning TrainJobs"
        lib -> modelRegistry "Registers models" "HTTP, plaintext"
        lib -> evalhub "Submits evaluation jobs" "HTTPS, verify off by default"
        lib -> hf "Downloads datasets/models" "HTTPS/443"

        kit -> k8s "TokenReview" "HTTPS/443, CA pinned"
        kit -> maas "Chat + embeddings" "HTTPS/443 via OpenShell proxy"
        kit -> vdb "Retrieval" "via OpenShell proxy"
        kit -> openshell "Hosted in"

        pc -> pypi "Prefetches packages at build" "HTTPS/443"
    }

    views {
        systemContext pc "SystemContext" {
            include *
            autoLayout
        }

        container pc "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape person
            }
        }
    }
}
