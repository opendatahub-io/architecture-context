workspace "Model Registry (RHOAI 3.7)" "Generated from architecture/rhoai-3.7/model-registry.md" {

    model {
        dataScientist = person "Data Scientist" "Registers, versions and browses models and catalogs"
        admin = person "Platform Admin" "Enables the modelregistry component and configures catalog sources"

        modelRegistry = softwareSystem "Model Registry" "Model Registry REST API, Model/MCP/Agent/Skill/Serving-Runtime Catalog API and async model-transfer Job" {
            registryServer = container "Registry Server" "Model Registry OpenAPI server (/api/model_registry/v1, v1alpha3); no in-process auth; 503 until DB ready" "Go, model-registry proxy, 8080/TCP HTTP"
            rbacProxy = container "kube-rbac-proxy" "Operator-injected auth proxy: TokenReview + SubjectAccessReview on registry Service" "8443/TCP HTTPS"
            catalogServer = container "Catalog Server" "Plugin server for model, MCP, agent, skill and serving-runtime catalogs; pglock leader election for ingestion" "Go, model-registry catalog, 8080/TCP HTTP"
            asyncJob = container "Async Upload Job" "Copies models between S3/OCI/URI, optional Sigstore signing, ModelCar packaging, registers result" "Python 3.12 Kubernetes Job"
            pythonClient = container "Python Client SDK" "model-registry PyPI package used by the Job and workbench users" "Python"
            isvcController = container "InferenceService Controller" "Optional KServe InferenceService to registry sync (upstream-only, not built for RHOAI)" "Go controller-runtime" "Upstream Only"
            csiInit = container "Storage Initializer" "Resolves model-registry:// URIs for KServe (upstream-only)" "Go" "Upstream Only"
            registryDb = container "Registry Database" "Registry metadata, one per instance" "MySQL 3306 / PostgreSQL 5432" "Database"
            catalogDb = container "Catalog Database" "Catalog storage and leader-election lock" "PostgreSQL 5432" "Database"
        }

        mrOperator = softwareSystem "model-registry-operator" "Creates per-namespace registry Deployments, Services, kube-rbac-proxy and DB wiring from ModelRegistry CRs" "Internal RHOAI"
        rhodsOperator = softwareSystem "rhods-operator" "Enables model-registry-operator and the catalog (modelregistry component)" "Internal RHOAI"
        dashboard = softwareSystem "odh-dashboard (model-registry module + BFF)" "UI for registry and catalogs; creates async-upload Jobs" "Internal RHOAI"
        kserve = softwareSystem "KServe" "InferenceService CRD; model-registry:// storage URIs" "Internal RHOAI"
        metadataImages = softwareSystem "odh-model-metadata-collection / odh-model-performance-data" "Init container images seeding default catalog and benchmark data" "Internal RHOAI"
        k8sApi = softwareSystem "Kubernetes API" "SubjectAccessReview, Service discovery, Job creation" "External"
        huggingFace = softwareSystem "Hugging Face Hub" "Model catalog source" "External"
        gitHosts = softwareSystem "Git hosts" "Skill catalog sources" "External"
        s3 = softwareSystem "S3 Storage" "Model artifact storage" "External"
        ociRegistry = softwareSystem "OCI Registry" "ModelCar images" "External"
        sigstore = softwareSystem "Sigstore (TUF, Fulcio, Rekor)" "Optional model signing" "External"

        # People
        dataScientist -> dashboard "Uses registry and catalog UI" "HTTPS/443"
        dataScientist -> pythonClient "Uses from workbenches"
        admin -> rhodsOperator "Enables modelregistry component"

        # Operators
        rhodsOperator -> mrOperator "Enables and manages"
        mrOperator -> registryServer "Deploys and configures flags"
        mrOperator -> rbacProxy "Injects"

        # Dashboard
        dashboard -> rbacProxy "Registry REST calls with user token" "HTTPS/8443"
        dashboard -> catalogServer "Catalog REST calls (auth delegated)" "HTTP/8080"
        dashboard -> k8sApi "SAR, Service discovery, create Job/Secret/ConfigMap" "HTTPS/6443"

        # Internal relationships
        rbacProxy -> registryServer "Forwards authorized requests" "HTTP/8080 in-pod"
        rbacProxy -> k8sApi "TokenReview / SubjectAccessReview" "HTTPS/6443"
        registryServer -> registryDb "Reads/writes metadata (GORM EmbedMD)" "MySQL/PG wire, optional TLS"
        catalogServer -> catalogDb "Stores catalog, pglock leader lock" "PostgreSQL/5432"
        catalogServer -> huggingFace "Ingests HF sources (leader only)" "HTTPS/443"
        catalogServer -> gitHosts "Ingests skill sources (leader only)" "HTTPS/443"
        metadataImages -> catalogServer "Seeds /shared-data via init containers"
        asyncJob -> pythonClient "Uses"
        pythonClient -> rbacProxy "Registers model version + artifact" "HTTPS/443"
        asyncJob -> s3 "Downloads / uploads models" "HTTPS/443"
        asyncJob -> ociRegistry "Pulls / pushes ModelCar (skopeo)" "HTTPS/443"
        asyncJob -> sigstore "Signs model (optional)" "HTTPS/443"
        k8sApi -> asyncJob "Runs Job"

        # KServe (upstream-only paths)
        isvcController -> k8sApi "Watches InferenceService, updates finalizer" "HTTPS/6443"
        isvcController -> rbacProxy "Records InferenceService / ServingEnvironment" "HTTPS/443 or HTTP/8080"
        kserve -> csiInit "Uses ClusterStorageContainer for model-registry://"
        csiInit -> registryServer "Resolves registry URIs" "HTTP/8080"
    }

    views {
        systemContext modelRegistry "SystemContext" {
            include *
            autoLayout
        }

        container modelRegistry "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape person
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
            element "Database" {
                shape cylinder
                background #dae8fc
                color #000000
            }
            element "Upstream Only" {
                background #d0d0d0
                color #000000
                border dashed
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
        }
    }
}
