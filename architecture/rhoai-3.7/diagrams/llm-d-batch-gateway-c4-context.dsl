workspace {
    model {
        user = person "Batch API User" "Submits large offline inference jobs via OpenAI Files/Batch APIs"

        batchGateway = softwareSystem "llm-d-batch-gateway" "OpenAI-compatible batch inference gateway with adaptive flow control" {
            apiserver = container "batch-gateway-apiserver" "OpenAI Files and Batch REST API; proxy-token and tenant checks" "Go HTTP Service, Deployment, 8000/TCP"
            processor = container "batch-gateway-processor" "Dequeues jobs, dispatches inference (sync/async), checkpoints results" "Go Worker, StatefulSet, 9090/TCP"
            gc = container "batch-gateway-gc" "Deletes expired jobs/files, recovers orphaned jobs" "Go Worker, Deployment, 9091/TCP"
        }

        gateway = softwareSystem "Platform Gateway" "Gateway API ingress with HTTPRoute /v1/batches, /v1/files" "Internal RHOAI"
        kuadrant = softwareSystem "Kuadrant" "Authorino AuthPolicy and Limitador RateLimitPolicy" "Internal RHOAI"
        maas = softwareSystem "Models-as-a-Service" "Tenant identity header contract (X-MaaS-Username)" "Internal RHOAI"
        router = softwareSystem "llm-d router / EPP" "Inference routing to vLLM via InferencePool; batch-llm-route SAR" "Internal RHOAI"
        llmdAsync = softwareSystem "llm-d-async" "Async dispatcher with metrics-driven flow control" "Internal RHOAI"

        postgres = softwareSystem "PostgreSQL" "Metadata, priority queue, events, leases" "External"
        objectStore = softwareSystem "Object Storage" "S3-compatible / GCS / PVC file store" "External"
        redis = softwareSystem "Redis / Valkey" "Async request/result queues" "External"
        k8s = softwareSystem "Kubernetes API" "Cluster API server" "External"
        otel = softwareSystem "OpenTelemetry Collector" "Trace collection" "External"

        user -> gateway "Uploads files, creates batches" "HTTPS/443"
        gateway -> kuadrant "Authenticates caller, rate limits" "ext_authz"
        gateway -> apiserver "Forwards with X-Gateway-Token + X-MaaS-Username" "HTTP(S)/8000"
        maas -> gateway "Defines tenant header contract"

        apiserver -> postgres "Stores metadata, enqueues jobs" "TCP/pgx"
        apiserver -> objectStore "Stores input files" "HTTPS/443"
        processor -> postgres "Dequeues, leases, progress" "TCP/pgx"
        processor -> objectStore "Reads inputs, writes checkpoints/outputs" "HTTPS/443"
        processor -> router "Sync inference with forwarded user token" "HTTP/HTTPS"
        processor -> redis "Async request/result queues" "TCP"
        llmdAsync -> redis "Consumes requests, publishes results" "TCP"
        llmdAsync -> router "Dispatches inference" "HTTP/HTTPS"
        gc -> postgres "Expires records, recovers orphans" "TCP/pgx"
        gc -> objectStore "Deletes expired files" "HTTPS/443"
        gc -> k8s "Watches processor StatefulSet and pods" "HTTPS/6443"
        apiserver -> otel "Exports traces" "OTLP gRPC/4317"
        processor -> otel "Exports traces" "OTLP gRPC/4317"
    }

    views {
        systemContext batchGateway "SystemContext" {
            include *
            autoLayout
        }

        container batchGateway "Containers" {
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
            }
        }
    }
}
