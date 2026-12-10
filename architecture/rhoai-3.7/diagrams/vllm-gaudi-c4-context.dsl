workspace {
    model {
        client = person "Inference Client" "Calls the OpenAI-compatible API through the platform gateway"

        vllmGaudi = softwareSystem "vllm-gaudi" "Intel Gaudi (HPU) plugin for vLLM, shipped as the odh-vllm-gaudi-rhel9 inference-server image" {
            apiServer = container "vLLM OpenAI API Server" "Upstream vLLM v0.16.0 OpenAI-compatible server; default 8000/TCP HTTP, no auth by default" "Python"
            hpuPlatform = container "HpuPlatform" "vLLM OOT platform: worker and attention-backend selection, block size 128, rejects logprobs" "Python plugin"
            hpuWorker = container "HPUWorker / Model Runner" "Model execution, KV-cache allocation, graph warmup, HCCL init" "Python"
            hpuOps = container "HPU Ops, Attention and Model Overrides" "Fused MoE, RoPE, LoRA, Mamba, quantization; V1/unified/MLA attention; HPU model implementations" "Python"
            hpuComm = container "HpuCommunicator / NIXL Connectors" "HCCL collectives and optional NIXL KV-cache transfer" "Python"
        }

        kserve = softwareSystem "KServe" "Deploys the image via csr-kserve-vllm-gaudi ClusterServingRuntime and Gaudi LLMInferenceServiceConfig" "Internal ODH"
        gateway = softwareSystem "Platform Gateway / Auth Proxy" "Provides exposure, TLS and authentication" "Internal ODH"
        konflux = softwareSystem "Konflux / konflux-central" "Builds the image (non-hermetic) from Dockerfile.konflux.gaudi" "Internal ODH"
        catalog = softwareSystem "model-metadata-collection" "Lists the Gaudi runtime in the runtime catalog" "Internal ODH"

        vllm = softwareSystem "vLLM (upstream)" "Core inference engine v0.16.0" "External"
        synapse = softwareSystem "Intel Gaudi SynapseAI + Habana PyTorch" "HPU driver stack 1.23.0-695, PyTorch 2.9.0, HCCL" "External"
        storage = softwareSystem "Model Storage" "HF Hub / S3 / PVC via KServe storage initializer" "External"
        buildSources = softwareSystem "Build-time Sources" "vault.habana.ai, CentOS Stream, EPEL, PyPI, GitHub" "External"
        peers = softwareSystem "Peer vLLM Gaudi Instances" "Other HPU ranks / decode instances" "External"

        client -> gateway "Sends inference requests" "HTTPS"
        gateway -> apiServer "Forwards OpenAI API calls" "HTTP/8000 (default)"
        apiServer -> hpuWorker "Schedules batches" "IPC"
        hpuPlatform -> hpuWorker "Forces worker_cls"
        hpuWorker -> hpuOps "Uses"
        hpuWorker -> hpuComm "Uses"
        hpuWorker -> synapse "Executes on HPU" "SynapseAI driver"
        hpuComm -> peers "Collectives and KV transfer (unencrypted)" "HCCL / NIXL"
        hpuWorker -> storage "Loads model weights" "HTTPS/443"
        vllmGaudi -> vllm "Plugs into via entry points"
        kserve -> vllmGaudi "Deploys as Gaudi serving runtime"
        konflux -> buildSources "Fetches packages and clones upstream" "HTTPS/443"
        konflux -> vllmGaudi "Builds image"
        catalog -> vllmGaudi "References runtime"
    }

    views {
        systemContext vllmGaudi "SystemContext" {
            include *
            autoLayout
        }

        container vllmGaudi "Containers" {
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
