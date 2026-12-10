workspace {
    model {
        operator = person "Platform Operator" "Deploys the evictor next to a vLLM KV-cache volume"

        evictor = softwareSystem "kv-cache-evictor" "Evicts cold vLLM filesystem KV-cache blocks at a high-water mark and optionally publishes BlockRemoved events" {
            pvcEvictor = container "pvc-evictor" "Entry point. Loads config from env and flags, handles SIGINT/SIGTERM, runs service" "Go 1.27.3"
            serviceOrch = container "Service Orchestrator" "Waits for mount and cache root, supervises workers, activator hysteresis (85% / 70%)" "Go package internal/service"
            crawler = container "Crawler Workers" "Scan vLLM cache layouts, split hex buckets by modulo, queue files with atime older than 60 min" "Go package internal/crawler"
            deleter = container "Deleter" "Batch deletion with atime re-check, optional rate limit and dry-run; resolves model name" "Go package internal/deleter"
            cleaner = container "Folder Cleaner" "Removes empty bucket directories after TTL" "Go package internal/cleaner"
            publisher = container "Events Publisher" "ZMQ PUB emitting msgpack BlockRemoved batches on kv@SHARED_STORAGE@model" "Go package internal/events, zmq4"
        }

        vllm = softwareSystem "vLLM Serving Pods" "llm-d / KServe LLMInferenceService model servers with file-based KV offload" "Internal RHOAI"
        cachePvc = softwareSystem "KV-Cache Volume" "Shared RWX PVC or local SSD holding *.bin KV blocks" "External"
        indexer = softwareSystem "llm-d KV-Cache Indexer / Router" "Maintains KV block index for prefix-cache-aware routing (inferred consumer)" "Internal RHOAI"
        konflux = softwareSystem "Konflux" "Builds quay.io/rhoai/odh-llm-d-kv-pvc-evictor-rhel9" "External"

        operator -> evictor "Deploys via Kustomize standalone or Helm (standalone or sidecar)"
        vllm -> cachePvc "Writes KV blocks and config.json" "Filesystem"
        evictor -> cachePvc "statfs, stat, readdir, unlink, rmdir" "Filesystem / POSIX"
        indexer -> evictor "Subscribes to BlockRemoved events" "ZMTP SUB 5570/TCP, plaintext, no auth"
        konflux -> evictor "Builds multi-arch FIPS-flagged image" "Tekton"

        pvcEvictor -> serviceOrch "Runs"
        serviceOrch -> crawler "Supervises"
        serviceOrch -> deleter "Supervises, toggles deletionActive"
        serviceOrch -> cleaner "Supervises"
        crawler -> deleter "Queues cold file paths" "In-process channel"
        deleter -> publisher "Hands off BlockRemoved batches"
        crawler -> cachePvc "readdir, stat atime" "Filesystem"
        deleter -> cachePvc "unlink .bin, read config.json" "Filesystem"
        cleaner -> cachePvc "rmdir empty dirs" "Filesystem"
        serviceOrch -> cachePvc "statfs usage" "Filesystem"
        indexer -> publisher "Subscribes" "ZMTP 5570/TCP"
    }

    views {
        systemContext evictor "SystemContext" {
            include *
            autoLayout
        }

        container evictor "Containers" {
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
