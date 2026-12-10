workspace "ogx-k8s-operator" "C4 model for the OGX Kubernetes operator (RHOAI 3.7)" {
    model {
        user = person "Platform User / Data Scientist" "Creates OGXServer resources (kubectl / GitOps)"
        client = person "API Client" "Calls the OGX API (inference, agents, etc.)"

        ogx = softwareSystem "ogx-k8s-operator" "Deploys and manages OGX (formerly Llama Stack) API servers from OGXServer CRs" {
            module = container "ogx-module" "Module operator: reconciles the cluster-scoped OGX component CR and installs the root operator overlay" "Go, controller-runtime, odh-platform-utilities"
            manager = container "Operator manager" "OGXServer controller: config generation, kustomize deploy, status polling, Praxis preflight/migration, legacy adoption" "Go, controller-runtime"
            webhook = container "Validating webhook" "vogxserver.kb.io; validates OGXServer CREATE/UPDATE on 9443/TCP" "Go, controller-runtime webhook"
            server = container "OGX server (managed workload)" "Per-OGXServer API server; 8321/TCP API, 9464/TCP metrics" "Python, odh-ogx-core / ogxai distribution 1.4.1"
            migration = container "Praxis migration Job" "Runs ogx migrate praxis into tenant-aware target DB" "Kubernetes Job"
        }

        rhoaiOperator = softwareSystem "RHOAI operator (opendatahub-operator)" "Deploys ogx-module and creates the OGX component CR" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes / OpenShift API" "kube-apiserver, APIServer TLS profile" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Serving certs and CA bundle injection" "Internal RHOAI"
        praxis = softwareSystem "Praxis gateway" "Authenticating gateway fronting OGX in Praxis mode (praxis-standalone)" "Internal RHOAI"
        ingressCtl = softwareSystem "Ingress controller / router" "Legacy external access via Kubernetes Ingress" "External"
        prometheus = softwareSystem "Prometheus / User Workload Monitoring" "Scrapes metrics; ogx:api_info:max recording rules" "Internal RHOAI"
        registry = softwareSystem "OCI registries" "quay.io, docker.io; distribution images and config labels" "External"
        providers = softwareSystem "Model providers" "vLLM and hosted inference APIs" "External"
        datastores = softwareSystem "PostgreSQL / Redis" "OGX storage and Praxis target DB" "External"
        legacy = softwareSystem "llama-stack-k8s-operator resources" "Legacy LlamaStackDistribution (adoption source)" "Internal RHOAI"

        rhoaiOperator -> module "Deploys; creates OGX CR" "HTTPS/6443 via kube-apiserver"
        module -> k8s "Applies CRD, RBAC, Deployment, ValidatingWebhookConfiguration" "HTTPS/6443, SA operator"
        user -> k8s "Creates OGXServer" "HTTPS/6443"
        k8s -> webhook "AdmissionReview" "HTTPS/443->9443, TLS"
        manager -> k8s "Watches OGXServer; applies per-instance resources; updates status" "HTTPS/6443, SA token"
        manager -> registry "Fetches distribution config labels (anonymous)" "HTTPS/443, HTTP fallback"
        manager -> server "Polls /v1/health, /v1/providers, /v1/version" "HTTP/8321, no TLS"
        manager -> migration "Creates Job" "via kube-apiserver"
        manager -> legacy "Adopts PVC / Service / Ingress" "via kube-apiserver"
        serviceCa -> webhook "Issues serving cert" "Annotation"
        client -> ingressCtl "Calls OGX API (legacy mode)" "HTTPS/443"
        ingressCtl -> server "Forwards" "HTTP/8321"
        client -> praxis "Calls OGX API (Praxis mode)" "HTTPS/443"
        praxis -> server "Forwards with x-user-id / x-tenant-id" "HTTP/8321"
        server -> providers "Inference" "HTTP/HTTPS, API keys"
        server -> datastores "Persists state" "PostgreSQL / Redis"
        migration -> datastores "Migrates data to target DB" "PostgreSQL"
        prometheus -> manager "Scrapes metrics" "HTTPS/8443, Bearer token"
        prometheus -> module "Scrapes metrics" "HTTPS/8443"
        prometheus -> server "Scrapes metrics" "HTTP/9464"
    }

    views {
        systemContext ogx "SystemContext" {
            include *
            autoLayout
        }

        container ogx "Containers" {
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
                background #1168bd
                color #ffffff
            }
            element "Container" {
                background #4a90e2
                color #ffffff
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
