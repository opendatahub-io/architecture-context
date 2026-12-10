workspace "training-hub" "RHOAI 3.7 - training-hub (Python library / CLI)" {
    model {
        user = person "Data Scientist" "Runs LLM post-training via Python API or thub CLI"

        trainingHub = softwareSystem "Training Hub" "Algorithm-focused Python API and CLI for LLM post-training (SFT, OSFT, LoRA, GRPO, GEPA, embedding, classifier); delegates to pluggable backends" {
            cli = container "thub CLI" "One subcommand per algorithm; YAML config + flag overrides" "Python console script"
            api = container "Python API" "sft, osft, lora_sft, lora_grpo/grpo, gepa, embedding_sft, classifier_sft" "Python"
            registry = container "AlgorithmRegistry" "Algorithm/Backend ABCs and create_algorithm() factory" "Python"
            backends = container "Backend adapters" "InstructLabTrainingSFT, MiniTrainerOSFT, UnslothLoRA, ARTLoRAGRPO, VeRLLoRAGRPO, GEPA, MLflowGEPA, SentenceTransformers, DecisionHead" "Python"
            callbacks = container "Callback system" "TrainingHubCallback hooks; class source serialized and exec()'d in torchrun workers" "Python"
            jit = container "JIT checkpoint" "SIGTERM flag + all-reduce MAX; checkpoint at next step boundary" "Python"
            ckpt = container "Checkpoint manager" "fsspec mirror/restore with .upload_complete marker" "Python"
            profiling = container "Profiling" "GPU memory and GPU-hour estimators" "Python"
        }

        trainer = softwareSystem "Kubeflow Trainer (TrainJob)" "Hosts training pods; supplies PET_* env and SIGTERM preemption (inferred)" "Internal ODH"
        workbench = softwareSystem "Workbenches" "Notebook images for interactive use (inferred)" "Internal ODH"
        ilab = softwareSystem "instructlab-training" "SFT engine (torchrun)" "Internal ODH"
        mini = softwareSystem "rhai-innovation-mini-trainer" "OSFT engine (torchrun)" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Experiment tracking; MLflowGEPA backend" "Internal ODH"
        serving = softwareSystem "Model serving (vLLM / OpenAI-compatible)" "LLM endpoint for GEPA" "Internal ODH"

        rlEngines = softwareSystem "RL / LoRA engines" "Unsloth+TRL, OpenPipe ART, verl (+vLLM rollout), sentence-transformers, gepa/litellm" "External"
        objStore = softwareSystem "Object storage" "S3 / MinIO / ODF / GCS / Azure checkpoint store" "External"
        hfHub = softwareSystem "Hugging Face Hub" "Model, tokenizer and dataset source" "External"
        wandb = softwareSystem "Weights & Biases" "Optional metrics logging" "External"
        peers = softwareSystem "Peer training pods" "torch.distributed ranks (c10d/NCCL, plaintext)" "External"

        user -> trainer "Submits TrainJob running training-hub"
        user -> workbench "Uses Python API interactively"
        trainer -> trainingHub "Runs; provides env topology and SIGTERM"
        workbench -> trainingHub "Imports"

        user -> cli "Runs thub <algorithm>"
        user -> api "Calls training_hub.<algorithm>()"
        cli -> registry "Resolves algorithm"
        api -> registry "Resolves algorithm"
        api -> profiling "Sizing estimates"
        registry -> backends "create_algorithm() dispatch"
        backends -> callbacks "Bridges engine callbacks"
        callbacks -> jit "Preemption hook"
        jit -> ckpt "Triggers save/upload"

        backends -> ilab "run_training() SFT" "Python / torchrun"
        backends -> mini "run_training() OSFT" "Python / torchrun"
        backends -> rlEngines "Training / rollouts" "Python / subprocess"
        backends -> serving "GEPA LLM calls via litellm" "HTTP(S), Bearer OPENAI_API_KEY"
        backends -> mlflow "Tracking / MLflowGEPA" "HTTP(S)"
        backends -> wandb "Metrics" "HTTPS/443"
        backends -> hfHub "Model download" "HTTPS/443"
        backends -> peers "Collectives" "TCP c10d/NCCL, no TLS"
        ckpt -> objStore "Mirror / restore checkpoints" "HTTPS/443, cloud credentials"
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
                background #6aa8ec
                color #ffffff
            }
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
