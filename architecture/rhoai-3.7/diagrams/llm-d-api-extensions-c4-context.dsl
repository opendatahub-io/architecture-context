workspace {
    model {
        operator = person "Platform Operator" "Launches vLLM with VLLM_PLUGINS and --worker-extension-cls"

        llmdExt = softwareSystem "llm-d-api-extensions" "Read-only server introspection endpoints added to vLLM via endpoint plugins" {
            configPlugin = container "ServerConfigPlugin" "GET /plugins/llm-d-server-introspection/config - launch config snapshot; works on render servers" "Python vLLM endpoint plugin (FastAPI router)"
            devicesPlugin = container "ServerDevicesPlugin" "GET /plugins/llm-d-server-introspection/devices - per-rank accelerator properties" "Python vLLM endpoint plugin (FastAPI router)"
            kvPlugin = container "ServerKVCachePlugin" "GET /plugins/llm-d-server-introspection/kv-cache - post-profiling KV cache capacity and groups" "Python vLLM endpoint plugin (FastAPI router)"
            workerExt = container "DeviceInfoWorkerExtension" "get_device_properties on each worker rank" "Python vLLM worker mixin"
            common = container "common / schemas" "Drift-tolerant reads, guarded init_state (503), nullable Pydantic schemas" "Python library modules"
        }

        vllm = softwareSystem "vLLM Server" "Host inference server; endpoint plugin framework, EngineClient, collective_rpc" "Internal RHOAI"
        router = softwareSystem "llm-d Router / Inference Scheduler" "Expected consumer using introspection data for routing and scheduling" "Internal RHOAI"
        nixl = softwareSystem "NIXL KV Transfer" "P/D disaggregation KV transfer; side-channel host/port reported only" "Internal RHOAI"
        gpu = softwareSystem "Accelerator Platform" "CUDA / ROCm via vLLM current_platform" "External"
        fastapi = softwareSystem "FastAPI / Pydantic" "Web framework and schema validation libraries" "External"

        operator -> vllm "Enables plugins via VLLM_PLUGINS"
        vllm -> configPlugin "Loads via vllm.endpoint_plugins (attach_router/init_state)"
        vllm -> devicesPlugin "Loads via vllm.endpoint_plugins"
        vllm -> kvPlugin "Loads via vllm.endpoint_plugins"
        vllm -> workerExt "Injects via --worker-extension-cls"
        configPlugin -> common "Uses"
        devicesPlugin -> common "Uses"
        kvPlugin -> common "Uses"
        configPlugin -> vllm "Reads VllmConfig / vllm.envs" "in-process"
        devicesPlugin -> workerExt "collective_rpc(get_device_properties) at startup" "vLLM internal IPC"
        kvPlugin -> vllm "Reads cache_config; get_kv_cache_group_metadata (optional)" "in-process"
        workerExt -> gpu "Reads device name, memory, capability" "in-process"
        configPlugin -> nixl "Reports side-channel host/port"
        router -> llmdExt "Queries introspection endpoints" "HTTP/8000"
        llmdExt -> fastapi "Built on"
    }

    views {
        systemContext llmdExt "SystemContext" {
            include *
            autoLayout
        }

        container llmdExt "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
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
