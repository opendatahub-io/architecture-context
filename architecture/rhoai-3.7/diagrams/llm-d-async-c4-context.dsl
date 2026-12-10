workspace {
    model {
        producer = softwareSystem "llm-d Batch Gateway / Coordinator" "Producer that enqueues latency-insensitive inference requests and reads results; embeds producer / producer-sql libraries" "Internal RHOAI"

        llmdAsync = softwareSystem "llm-d-async" "Asynchronous dispatch processor: consumes broker queues, gates on pool capacity and tenant quota, dispatches to the inference gateway, publishes results" {
            runner = container "Async Processor" "Runner: lifecycle, flags, graceful drain; health :8081, metrics :9090" "Go service (Deployment)"
            flow = container "Transport Flow" "redis-sortedset, redis-pubsub (deprecated), gcp-pubsub, sql (experimental)" "Go package"
            gates = container "Dispatch Gates" "Prometheus/GMP, endpoint-scrape, quota, tier-priority, composite, wait-on-refuse" "Go package"
            merge = container "Merge Policy" "random-robin / tier-priority; stamps objective and fairness headers" "Go plugin"
            workers = container "Worker Pools" "HTTP inference client, retry/backoff, cancellation, body transforms" "Go package"
            producerLibs = container "Producer Libraries" "api, pipeline, producer, producer-sql Go modules" "Go library"

            runner -> flow "Starts"
            flow -> gates "Applies queue-level gates"
            flow -> merge "Feeds messages"
            merge -> workers "Per-pool channels"
            workers -> gates "Applies pool-level gates"
        }

        gateway = softwareSystem "llm-d Router / Inference Gateway" "Envoy + EPP (Gateway API Inference Extension) in front of vLLM InferencePool" "Internal RHOAI"
        vllm = softwareSystem "vLLM InferencePool" "Model servers" "Internal RHOAI"
        thanos = softwareSystem "OpenShift Monitoring (Thanos Querier)" "Prometheus query API for saturation/budget gates" "Internal RHOAI"
        redis = softwareSystem "Redis / Valkey" "Request/result queues, lease claims, quota counters" "External"
        postgres = softwareSystem "PostgreSQL" "sql transport queues, results, quotas, schema" "External"
        pubsub = softwareSystem "GCP Pub/Sub + Cloud Monitoring" "gcp-pubsub transport and backlog metrics" "External"
        gmp = softwareSystem "Google Managed Prometheus" "Gate queries on GKE" "External"
        s3 = softwareSystem "S3-compatible Storage" "Media objects for multipart transforms" "External"
        gcs = softwareSystem "Google Cloud Storage" "Signed-URL audio download" "External"
        otel = softwareSystem "OTLP Collector" "Distributed tracing" "External"
        k8s = softwareSystem "Kubernetes API" "Rest config; TokenReview/SubjectAccessReview for metrics auth" "External"
        prometheus = softwareSystem "Prometheus (PodMonitor)" "Scrapes llm_d_async_* metrics" "External"

        producer -> redis "Enqueues requests, reads results" "RESP/6379"
        producer -> postgres "Inserts async_requests, reads async_results" "Postgres/5432"
        producer -> producerLibs "Embeds"

        flow -> redis "Consumes, lease-claims, publishes results" "RESP/6379, TLS if rediss://"
        flow -> postgres "Migrates schema, leases partitions, publishes results" "Postgres/5432, sslmode"
        flow -> pubsub "Consumes subscriptions, publishes results" "gRPC/HTTPS 443"
        gates -> thanos "Saturation/budget queries" "HTTP(S)/9090-9091, bearer token"
        gates -> gmp "Gate queries" "HTTPS/443, GCP ADC"
        workers -> gateway "POST igw_base_url + request_path_url" "HTTP/HTTPS, optional TLS 1.2+/mTLS"
        workers -> s3 "Fetches media" "HTTP/HTTPS, AWS SigV4"
        workers -> gcs "Downloads allowlisted signed URLs" "HTTPS/443"
        runner -> otel "Exports traces" "gRPC/4317, plaintext by default"
        runner -> k8s "Rest config, TokenReview/SAR" "HTTPS/443"
        prometheus -> runner "Scrapes /metrics" "HTTP/9090, no auth by chart default"
        gateway -> vllm "Routes inference" "HTTP/8000"
    }

    views {
        systemContext llmdAsync "SystemContext" {
            include *
            autoLayout
        }

        container llmdAsync "Containers" {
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
