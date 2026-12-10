workspace {
    model {
        user = person "Data Scientist" "Creates training jobs, HPO experiments, Spark sessions and model registrations from notebooks or scripts"

        kubeflowSdk = softwareSystem "Kubeflow SDK (kubeflow-sdk)" "Unified Kubeflow Python SDK (pip package kubeflow). Client library that runs in the user's Python process with the user's identity." {
            trainer = container "kubeflow.trainer" "TrainerClient: TrainJob lifecycle; Kubernetes, local process and container backends" "Python module"
            rhai = container "kubeflow.trainer.rhai" "RHAI trainers (Transformers, TrainingHub, SpeculativeDecoding); injects progression metrics, JIT checkpointing, S3/PVC wiring and vLLM sidecar into TrainJobs" "Python module (midstream)"
            optimizer = container "kubeflow.optimizer" "OptimizerClient: Katib Experiments and Trials" "Python module"
            spark = container "kubeflow.spark" "SparkClient: SparkConnect sessions and PySpark Connect client" "Python module"
            hub = container "kubeflow.hub" "ModelRegistryClient and upload_artifact over model-registry client" "Python module"
            pipelines = container "kubeflow.pipelines" "Re-export of kfp.kubeflow_client and KFP DSL" "Python module"
            common = container "kubeflow.common" "KubernetesBackendConfig, namespace detection, structured logging" "Python module"
            injected = container "Injected training-pod code" "Progression metrics HTTP server (0.0.0.0:28080, no auth), SIGTERM checkpoint handler, vllm-sidecar (localhost:8234)" "Generated Python in training pods"
        }

        k8sApi = softwareSystem "Kubernetes API server" "Enforces RBAC and admission for all CR operations" "External"
        trainerOp = softwareSystem "Kubeflow Trainer (ODH)" "Reconciles TrainJobs; polls RHAI metrics port; hosts status endpoint" "Internal ODH"
        katib = softwareSystem "Katib" "Hyperparameter optimization (Experiment, Trial)" "Internal ODH"
        sparkOp = softwareSystem "Spark Operator" "Reconciles SparkConnect; runs Spark Connect server" "Internal ODH"
        modelRegistry = softwareSystem "Model Registry" "Model and version metadata" "Internal ODH"
        dsp = softwareSystem "Data Science Pipelines (KFP)" "Pipeline submission and execution" "Internal ODH"
        workbench = softwareSystem "Workbench / universal training images" "Delivery vehicles with the SDK pre-installed" "Internal ODH"
        s3 = softwareSystem "S3-compatible storage" "Checkpoints and model artifacts" "External"
        oci = softwareSystem "OCI registry" "Model artifact upload target" "External"
        pypi = softwareSystem "PyPI" "pip install of user packages in training pods" "External"
        hf = softwareSystem "HuggingFace Hub" "Verifier model configs for speculator training" "External"
        github = softwareSystem "GitHub raw content" "Trainer runtime YAMLs for local container backend" "External"

        user -> kubeflowSdk "Uses from notebook or script" "Python API"
        workbench -> kubeflowSdk "Ships pre-installed"

        rhai -> trainer "Extends"
        trainer -> common "Uses"
        optimizer -> common "Uses"
        spark -> common "Uses"

        common -> k8sApi "CR CRUD, pod logs, events, Secret reads" "HTTPS/6443, user or SA token"
        trainer -> k8sApi "Creates/watches TrainJobs, reads runtimes" "HTTPS/6443"
        rhai -> k8sApi "Reads Data Connection Secret; creates annotated TrainJob" "HTTPS/6443"
        optimizer -> k8sApi "Creates Experiments, lists Trials" "HTTPS/6443"
        spark -> k8sApi "Creates SparkConnect; port-forward" "HTTPS/6443"
        spark -> sparkOp "PySpark Connect session" "gRPC/15002, no TLS"
        hub -> modelRegistry "Registers models and versions" "HTTPS/443, Bearer user_token"
        hub -> s3 "upload_artifact" "HTTPS/443"
        hub -> oci "upload_artifact" "HTTPS/443"
        pipelines -> dsp "Submits pipelines" "kfp client"

        k8sApi -> trainerOp "TrainJob watch events"
        k8sApi -> katib "Experiment watch events"
        k8sApi -> sparkOp "SparkConnect watch events"
        trainerOp -> injected "Polls progression metrics" "HTTP/28080, no auth"
        injected -> trainerOp "Pushes trainerStatus" "HTTPS, Bearer projected SA token"
        injected -> s3 "Uploads checkpoints" "HTTPS/443, AWS keys"
        injected -> pypi "pip install" "HTTPS/443"
        injected -> hf "Downloads verifier config" "HTTPS/443, HF_TOKEN"
        trainer -> github "Fetches runtime YAMLs (container backend)" "HTTPS/443"
    }

    views {
        systemContext kubeflowSdk "SystemContext" {
            include *
            autoLayout
        }

        container kubeflowSdk "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
        }
    }
}
