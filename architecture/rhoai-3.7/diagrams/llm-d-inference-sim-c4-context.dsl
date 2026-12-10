workspace {
    model {
        tester = person "Platform / CI Engineer" "Tests llm-d routing, scheduling and observability without GPUs"

        sim = softwareSystem "llm-d-inference-sim" "GPU-free vLLM/SGLang API simulator: HTTP + gRPC, Prometheus metrics, simulated KV cache and ZMQ KV events" {
            simulator = container "llm-d-inference-sim" "Serves OpenAI/Anthropic/vLLM HTTP and VllmEngine gRPC on 8000/TCP (cmux); synthetic responses with simulated latency" "Go (fasthttp, grpc-go, cmux)"
            render = container "vllm-render sidecar" "Real tokenization and chat-template rendering (optional, --render-url)" "vllm/vllm-openai-cpu v0.34.0"
            datasetTool = container "dataset-tool" "Offline CLI that builds SQLite response datasets" "Go CLI"
            zmqListener = container "zmq-listener" "Debug utility that logs decoded KV-cache events" "Python (pyzmq, msgpack)"
            dataset = container "SQLite response dataset" "Prompt/response pairs for dataset mode" "SQLite file" "Database"
        }

        router = softwareSystem "llm-d router / inference scheduler (EPP)" "Routes inference to model-server pods; scrapes metrics" "Internal Platform"
        kvIndexer = softwareSystem "llm-d router KV indexer" "Consumes KV-cache events for KV-aware routing" "Internal Platform"
        pdSidecar = softwareSystem "llm-d routing sidecar (P/D)" "Resolves Mooncake remote engine IDs" "Internal Platform"
        routerLib = softwareSystem "llm-d-router Go library" "kvevents and kvblock packages compiled into the simulator" "Internal Platform"
        prometheus = softwareSystem "Prometheus" "Metrics collection" "External"
        hf = softwareSystem "Hugging Face Hub" "Model and dataset downloads" "External"

        tester -> sim "Deploys via kustomize/Helm and sends test traffic"
        router -> simulator "Inference requests, /metrics" "HTTP/8000"
        pdSidecar -> simulator "GET /query" "HTTP/8000"
        prometheus -> simulator "Scrapes /metrics" "HTTP/8000"
        simulator -> kvIndexer "Publishes KV-cache events" "ZMQ PUB/5557"
        kvIndexer -> simulator "Replay requests" "ZMQ ROUTER"
        simulator -> zmqListener "Publishes KV-cache events (debug)" "ZMQ PUB/5557"
        simulator -> render "Tokenize / render" "HTTP/8082 localhost"
        simulator -> dataset "Reads responses"
        simulator -> hf "Downloads dataset (--dataset-url)" "HTTPS/443"
        render -> hf "Downloads tokenizer/model files (HF_TOKEN)" "HTTPS/443"
        datasetTool -> hf "Fetches datasets (optional HF_TOKEN)" "HTTPS/443"
        datasetTool -> dataset "Builds"
        simulator -> routerLib "Uses event types and block hashing" "Go import"
    }

    views {
        systemContext sim "SystemContext" {
            include *
            autoLayout
        }

        container sim "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal Platform" {
                background #7ed321
            }
            element "Database" {
                shape Cylinder
            }
        }
    }
}
