workspace "ModelExpress (RHOAI 3.7)" "Model weight coordinator and operator" {
    model {
        user = person "Platform Admin / Data Scientist" "Creates ModelExpressServer CRs"

        modelexpress = softwareSystem "ModelExpress" "Rust operator plus gRPC coordinator that tracks where model weights live so inference workers can load via P2P RDMA, server cache or storage" {
            operator = container "modelexpress-operator-openshift" "Reconciles ModelExpressServer CRs into per-namespace server stacks; inherits cluster TLS profile; serves TLS metrics with TokenReview/SAR" "Rust, kube-rs" "Operator"
            server = container "modelexpress-server" "gRPC coordinator: ModelService, P2pService, RefitService, RefitCollectiveService, Health; Prometheus metrics on 9401" "Rust, tonic + axum" "Server"
            cache = container "Model cache" "PVC or emptyDir at /var/cache/modelexpress" "Kubernetes volume" "Storage"
            client = container "modelexpress client" "Python package embedded in inference workers (NIXL/RDMA transfer, load strategies); Rust/Go SDKs" "Python / Rust / Go" "Library"
        }

        platformOperator = softwareSystem "opendatahub-operator / rhods-operator" "Installs the operator from config/manifests/overlays/odh and injects RELATED_IMAGE_ODH_MODELEXPRESS_IMAGE" "Internal ODH"
        runtimes = softwareSystem "Inference runtimes" "vLLM, SGLang, NVIDIA Dynamo, KServe workloads" "Internal ODH"
        kubeApi = softwareSystem "Kubernetes API Server" "CRDs, SSA, TokenReview, SubjectAccessReview, ModelMetadata/ModelCacheEntry CRs" "External"
        apiserverCfg = softwareSystem "OpenShift APIServer config" "Cluster TLS security profile" "External"
        serviceCa = softwareSystem "OpenShift service-CA" "Issues operator metrics serving certificate" "External"
        prometheus = softwareSystem "OpenShift Monitoring (Prometheus)" "Scrapes operator and server metrics" "Internal ODH"
        istio = softwareSystem "Istio ambient mesh" "Optional HBONE mesh enrollment" "External"
        redis = softwareSystem "Redis" "User-provided metadata backend" "External"
        hf = softwareSystem "Hugging Face Hub" "Model source" "External"
        ngc = softwareSystem "NVIDIA NGC" "Model source" "External"
        s3 = softwareSystem "S3-compatible storage" "Model source" "External"

        user -> kubeApi "Creates ModelExpressServer CR" "HTTPS/443"
        platformOperator -> operator "Deploys via Kustomize overlay"
        operator -> kubeApi "Watches CRs, SSA applies Deployment/Service/PVC/NetworkPolicy/RBAC, patches status" "HTTPS/443, SA token"
        operator -> apiserverCfg "Watches TLS profile" "HTTPS/443"
        operator -> server "Deploys and configures (one per CR)"
        serviceCa -> operator "Provides metrics TLS cert"
        prometheus -> operator "Scrapes /metrics" "HTTPS/8443, Bearer + SAR"
        prometheus -> server "Scrapes /metrics" "HTTP/9401, no auth"

        runtimes -> client "Embeds"
        client -> server "Model cache, P2P metadata, RL refit" "gRPC/8001, h2c or TLS 1.2+, optional SA token"
        client -> client "NIXL RDMA weight transfer (worker-to-worker)" "RDMA"
        server -> cache "Reads/writes model files"
        server -> kubeApi "TokenReview; Kubernetes metadata backend" "HTTPS/443"
        server -> redis "Metadata backend (P2P, refit)" "RESP/6379"
        server -> hf "Downloads models" "HTTPS/443, HF_TOKEN"
        server -> ngc "Downloads models" "HTTPS/443, NGC_API_KEY"
        server -> s3 "Downloads models" "HTTPS/443, SigV4"
        istio -> server "Optional mesh traffic" "HBONE/15008 mTLS"
    }

    views {
        systemContext modelexpress "SystemContext" {
            include *
            autoLayout
        }

        container modelexpress "Containers" {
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
            element "Storage" {
                shape Cylinder
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal ODH" {
                background #7ed321
                color #000000
            }
        }
    }
}
