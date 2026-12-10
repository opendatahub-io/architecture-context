workspace {
    model {
        operator = person "Platform Operator" "Deploys llm-d inference pools with KV-cache-aware routing"

        kvcache = softwareSystem "llm-d-kv-cache" "Global KV-cache block index built from vLLM KVEvents, used to score pods for KV-cache-aware routing" {
            manager = container "kv-cache-manager" "ZMQ KV-event subscriber, in-process indexer, HTTP scoring and metrics API (examples/kv_events/online)" "Go service, :8080 HTTP, :5557 ZMQ"
            indexerLib = container "KV-Cache Indexer libraries" "pkg/kvcache, pkg/kvcache/kvblock, pkg/kvevents, pkg/tokenization (moved to llm-d-router)" "Go library"
            udsTokenizer = container "UDS Tokenizer" "Tokenization and chat-template rendering over a Unix domain socket" "Python gRPC sidecar"
            pvcEvictor = container "PVC Evictor" "Deletes cold KV-cache files on offload PVCs; optionally publishes BlockRemoved events" "Python service"
            fsBackend = container "llmd_fs_backend" "GPU to filesystem KV-block offload connector for vLLM OffloadingConnector (final 0.23, upstreamed)" "Python/C++/CUDA wheel"
        }

        vllm = softwareSystem "vLLM model servers" "Publish KV block events; KServe LLMInferenceService / llm-d" "Internal RHOAI"
        router = softwareSystem "llm-d-router / inference scheduler" "Consumes KV-cache scores for routing" "Internal RHOAI"
        redis = softwareSystem "Redis / Valkey" "Optional shared KV-block index backend" "External"
        hf = softwareSystem "Hugging Face Hub" "Tokenizer downloads" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scraping" "External"
        otel = softwareSystem "OpenTelemetry Collector" "Trace export (library only)" "External"
        pvc = softwareSystem "KV-cache PVC" "Persistent storage for offloaded KV blocks" "External"

        operator -> kvcache "Deploys via Helm reference chart"
        vllm -> manager "Publishes BlockStored/BlockRemoved" "ZMQ msgpack 5557/TCP, plaintext, no auth"
        router -> manager "Requests pod scores" "HTTP 8080/TCP, plaintext, no auth"
        router -> indexerLib "Imports indexer" "Go library"
        manager -> indexerLib "Embeds"
        manager -> udsTokenizer "Tokenize / RenderChatTemplate" "gRPC over UDS, insecure"
        manager -> redis "Reads/writes shared index (optional)" "RESP/TCP, TLS only with rediss://"
        manager -> hf "Downloads tokenizers" "HTTPS 443, HF_TOKEN"
        udsTokenizer -> hf "Downloads tokenizers" "HTTPS 443, HF_TOKEN"
        manager -> otel "Exports traces (library path)" "OTLP/gRPC 4317, insecure"
        prometheus -> manager "Scrapes /metrics" "HTTP 8080/TCP"
        pvcEvictor -> pvc "Deletes cold files" "POSIX FS"
        pvcEvictor -> manager "Publishes BlockRemoved (optional)" "ZMQ PUB, plaintext"
        vllm -> fsBackend "Loads offloading connector" "in-process"
        fsBackend -> pvc "Writes/reads KV blocks" "POSIX FS"
    }

    views {
        systemContext kvcache "SystemContext" {
            include *
            autoLayout
        }

        container kvcache "Containers" {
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
        }
    }
}
