workspace {
    model {
        user = person "Data Scientist / ML Engineer" "Runs LLM post-training from notebooks or TrainJobs"

        trainingHub = softwareSystem "Training Hub" "Python SDK and thub CLI for LLM post-training (SFT, OSFT, LoRA, GRPO, GEPA, embedding, classifier)" {
            api = container "Public Python API" "sft, osft, lora_sft, lora_grpo, grpo, gepa, embedding_sft, classifier_sft, estimators" "Python"
            cli = container "thub CLI" "One subcommand per algorithm; YAML --config with overrides" "Python console script"
            registry = container "AlgorithmRegistry" "Strategy + Registry mapping algorithms to pluggable backends" "Python"
            backends = container "Algorithm Backends" "instructlab-training, mini-trainer, unsloth, ART, verl, gepa/mlflow, sentence-transformers, decision head" "Python"
            callbacks = container "Callback Adapters" "Backend-agnostic callbacks serialized into torchrun workers" "Python"
            checkpoints = container "Checkpoint Manager" "JIT SIGTERM checkpointing and fsspec remote mirror/restore" "Python"
            estimators = container "Profiling Estimators" "GPU memory and GPU-hour estimation" "Python"
        }

        kfTrainer = softwareSystem "Kubeflow Trainer" "TrainJob / PyTorchJob; supplies PET_* torchrun env" "Internal ODH"
        workbench = softwareSystem "Workbenches" "Notebook images that install the SDK" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Experiment tracking; GEPA mlflow backend" "Internal ODH"
        modelServing = softwareSystem "Model Serving (vLLM)" "OpenAI-compatible LLM endpoint for GEPA" "Internal ODH"
        objStore = softwareSystem "S3-compatible Object Storage" "Checkpoint mirror/restore (ODF, MinIO, AWS S3, GCS, Azure)" "External"
        hfHub = softwareSystem "HuggingFace Hub" "Model and dataset downloads" "External"
        wandb = softwareSystem "Weights & Biases" "Optional metrics logging" "External"
        peers = softwareSystem "Peer Training Pods" "torchrun rendezvous and NCCL collectives" "External"

        user -> workbench "Uses SDK interactively"
        user -> kfTrainer "Submits TrainJob running thub"
        workbench -> api "Imports"
        kfTrainer -> cli "Runs in training pod; injects PET_* env"
        cli -> registry "create_algorithm()"
        api -> registry "create_algorithm()"
        registry -> backends "Dispatches to"
        backends -> callbacks "Uses"
        backends -> checkpoints "Uses"

        backends -> peers "c10d / NCCL rendezvous" "TCP/user-defined, plaintext"
        backends -> hfHub "Downloads models/datasets" "HTTPS/443"
        checkpoints -> objStore "Mirrors/restores checkpoints" "HTTPS/443, AWS creds"
        backends -> mlflow "Logs metrics" "HTTP(S)/user-defined"
        backends -> wandb "Logs metrics" "HTTPS/443"
        backends -> modelServing "GEPA LM calls via litellm" "HTTP(S)/user-defined"
    }

    views {
        systemContext trainingHub "SystemContext" {
            include *
            autoLayout
        }

        container trainingHub "Containers" {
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
        }
    }
}
