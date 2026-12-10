workspace {
    model {
        dataScientist = person "Data Scientist / MLOps" "Registers and discovers models through the Dashboard, SDK or REST API"
        admin = person "Platform Admin" "Enables the AI Hub component and creates ModelRegistry instances"

        mro = softwareSystem "model-registry-operator" "Reconciles AIHub, ModelRegistry and Catalog CRs. Provisions model registry REST servers, the Model Catalog, PostgreSQL backends, kube-rbac-proxy auth and ingress" {
            aihub = container "aihub-controller-manager" "Meta-operator. Applies the child operator bundle from /opt/manifests-template and ensures the singleton Catalog CR. Metrics on 8443/TCP HTTPS" "Go Operator (aihub subcommand)"
            mrOperator = container "model-registry-operator-controller-manager" "Reconciles ModelRegistry CRs. Serves mutating, validating and conversion webhooks on 9443/TCP. Drives storage version migration" "Go Operator (modelregistry subcommand)"
            catOperator = container "catalog-controller-manager" "Reconciles the singleton Catalog CR. Serves Catalog validating webhook on 9443/TCP" "Go Operator (catalog subcommand)"
            registry = container "Model Registry instance" "Per-CR Deployment: rest-container 8080/TCP HTTP behind kube-rbac-proxy 8443/TCP HTTPS" "Operand"
            registryDb = container "Registry PostgreSQL" "Optional operator-managed PostgreSQL 16 with PVC, 5432/TCP, sslmode=disable by default" "Database"
            catalog = container "model-catalog" "Catalog REST 8080/TCP behind kube-rbac-proxy 8443/TCP; init containers load catalog and benchmark data" "Operand"
            catalogDb = container "Catalog PostgreSQL" "PostgreSQL 16, 5432/TCP" "Database"
        }

        rhods = softwareSystem "rhods-operator" "RHOAI platform operator. Creates the AIHub component CR and supplies Auth admin groups" "Internal RHOAI"
        dashboard = softwareSystem "RHOAI Dashboard / AutoML UI BFF" "UI and BFF that manage and call model registries" "Internal RHOAI"
        gateway = softwareSystem "data-science-gateway" "Platform Gateway API ingress; path-routed HTTPRoutes" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes / OpenShift API" "kube-apiserver, OpenShift config, user, route and image APIs; TokenReview and SubjectAccessReview" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Issues serving certificates for webhooks, metrics and kube-rbac-proxy" "External"
        prometheus = softwareSystem "Prometheus" "Scrapes operator metrics via ServiceMonitor" "External"
        extDb = softwareSystem "External PostgreSQL / MySQL" "User-provided registry database" "External"
        imageRegistry = softwareSystem "Image registries" "Source of catalog and benchmark data images (ImageStream import)" "External"

        admin -> dashboard "Enables AI Hub, creates registries"
        dataScientist -> gateway "Calls registry and catalog REST APIs" "HTTPS/443, Bearer token"
        dashboard -> k8s "Creates ModelRegistry CRs" "HTTPS/6443"
        dashboard -> registry "Calls registry API (AutoML BFF)" "HTTPS/8443"
        rhods -> k8s "Creates AIHub CR" "HTTPS/6443"

        gateway -> registry "Routes /model-registry/{name}/" "HTTPS/8443"
        gateway -> catalog "Routes catalog requests" "HTTPS/8443"

        aihub -> k8s "Applies child CRDs, Deployments, webhooks, RBAC, NetworkPolicies; ensures Catalog CR" "HTTPS/6443, SA token"
        aihub -> mrOperator "Deploys"
        aihub -> catOperator "Deploys"
        mrOperator -> k8s "Reconciles registry resources, Groups, HTTPRoutes, Routes" "HTTPS/6443, SA token"
        catOperator -> k8s "Reconciles catalog resources, ImageStreams" "HTTPS/6443, SA token"
        k8s -> mrOperator "Admission and conversion webhooks" "HTTPS/9443, service-ca TLS"
        k8s -> catOperator "Catalog validating webhook" "HTTPS/9443, service-ca TLS"
        mrOperator -> registry "Creates and manages"
        mrOperator -> registryDb "Creates and manages"
        catOperator -> catalog "Creates and manages"
        catOperator -> catalogDb "Creates and manages"
        catOperator -> imageRegistry "Imports data images via ImageStream" "HTTPS/443"

        registry -> k8s "TokenReview + SubjectAccessReview (kube-rbac-proxy)" "HTTPS/6443"
        catalog -> k8s "TokenReview + SubjectAccessReview (kube-rbac-proxy)" "HTTPS/6443"
        registry -> registryDb "Reads/writes metadata" "PostgreSQL/5432"
        registry -> extDb "Reads/writes metadata (alternative)" "PostgreSQL 5432 / MySQL 3306, optional TLS"
        catalog -> catalogDb "Reads/writes catalog" "PostgreSQL/5432"

        serviceCa -> mro "Provides serving certificates"
        prometheus -> aihub "Scrapes /metrics" "HTTPS/8443, Bearer + SAR"
        prometheus -> mrOperator "Scrapes /metrics" "HTTPS/8443, Bearer + SAR"
    }

    views {
        systemContext mro "SystemContext" {
            include *
            autoLayout
        }

        container mro "Containers" {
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
            element "Database" {
                shape Cylinder
            }
            element "Person" {
                shape Person
            }
        }
    }
}
