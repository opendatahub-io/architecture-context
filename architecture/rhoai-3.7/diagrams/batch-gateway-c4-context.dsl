workspace "batch-gateway (RHOAI 3.7)" "OpenAI-compatible batch inference gateway for llm-d" {
    model {
        user = person "API Client / Data Scientist" "Submits offline batch inference jobs via the OpenAI Batch and Files APIs"
        admin = person "Platform Admin" "Enables batch gateway on the DataScienceCluster and provisions backend secrets"

        batchGateway = softwareSystem "batch-gateway" "OpenAI-compatible batch inference gateway (/v1/batches, /v1/files) running jobs against llm-d as sheddable traffic" {
            apiserver = container "batch-gateway-apiserver" "REST API for batches and files; trusts tenant header behind shared proxy token" "Go, Deployment, 8000/TCP + 8081/TCP"
            processor = container "batch-gateway-processor" "Dequeues jobs, builds per-model plan files, dispatches inference (sync HTTP or async queue) with AIMD concurrency" "Go, StatefulSet, 9090/TCP"
            gc = container "batch-gateway-gc" "Deletes expired jobs/files; recovers jobs from dead processor replicas" "Go, Deployment, 9091/TCP"
        }

        operator = softwareSystem "batch-gateway-operator" "Deploys batch-gateway and async-processor from the LLMBatchGateway CR" "Internal RHOAI"
        rhoaiOperator = softwareSystem "RHOAI Operator" "DataScienceCluster aigateway.batchGateway" "Internal RHOAI"
        extGateway = softwareSystem "OpenShift Gateway (openshift-ai-inference)" "External ingress; Kuadrant AuthPolicy (TokenReview) and RateLimitPolicy" "Internal RHOAI"
        intGateway = softwareSystem "batch-internal-gateway" "ClusterIP-only Gateway; batch-llm-route with SubjectAccessReview on llminferenceservices" "Internal RHOAI"
        asyncProcessor = softwareSystem "llm-d-async async-processor" "Consumes async dispatch queue with Prometheus-budget gates" "Internal RHOAI"
        llmd = softwareSystem "llm-d Router / EPP / InferencePool" "Inference scheduling; batch InferenceObjective (sheddable band)" "Internal RHOAI"
        kserve = softwareSystem "KServe LLMInferenceService" "Model serving (vLLM) and authorization target" "Internal RHOAI"
        rhcl = softwareSystem "Red Hat Connectivity Link" "Authorino + Limitador" "Internal RHOAI"

        postgres = softwareSystem "PostgreSQL" "Metadata, priority queue, events, optional async SQL transport" "External"
        redis = softwareSystem "Redis / Valkey" "Async dispatch queues (optional)" "External"
        objectStore = softwareSystem "Object Storage (S3 / GCS / RWX PVC)" "Batch input/output files" "External"
        k8s = softwareSystem "Kubernetes API" "TokenReview, SubjectAccessReview, pod watch" "External"
        otel = softwareSystem "OpenTelemetry Collector" "Trace collection" "External"
        prometheus = softwareSystem "Prometheus" "Metrics scrape and alerts" "External"

        user -> extGateway "Uploads files, creates and polls batches" "HTTPS/443, Bearer token"
        admin -> rhoaiOperator "Sets aigateway.batchGateway Managed"
        rhoaiOperator -> operator "Enables"
        operator -> batchGateway "Deploys and configures (LLMBatchGateway CR)"
        operator -> asyncProcessor "Deploys (async mode)"
        rhcl -> extGateway "AuthPolicy / RateLimitPolicy"
        extGateway -> k8s "TokenReview" "HTTPS/6443"
        extGateway -> apiserver "Forwards with X-Gateway-Token + X-MaaS-Username" "HTTP or HTTPS/8000"

        apiserver -> postgres "Job/file metadata, enqueue" "PostgreSQL/5432"
        apiserver -> objectStore "Upload/download files" "HTTPS/443"
        processor -> postgres "Dequeue, status, checkpoints" "PostgreSQL/5432"
        processor -> objectStore "Read input, upload output" "HTTPS/443"
        processor -> redis "Async enqueue" "RESP/6379"
        processor -> llmd "Sync inference with forwarded Authorization" "HTTP/HTTPS"
        asyncProcessor -> redis "Consume requests" "RESP/6379"
        asyncProcessor -> intGateway "Inference with forwarded Bearer token" "HTTP/HTTPS 80/443"
        intGateway -> k8s "SubjectAccessReview" "HTTPS/6443"
        intGateway -> llmd "Routes batch traffic" "HTTPS"
        llmd -> kserve "Schedules to vLLM pods" "HTTPS/8000"
        gc -> postgres "Delete expired, recover orphans" "PostgreSQL/5432"
        gc -> objectStore "Delete expired objects" "HTTPS/443"
        gc -> k8s "Watch processor pods/statefulsets" "HTTPS/6443"
        batchGateway -> otel "Traces" "OTLP gRPC/4317"
        prometheus -> batchGateway "Scrapes 8081/9090/9091" "HTTP"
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
                background #6fa8dc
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
