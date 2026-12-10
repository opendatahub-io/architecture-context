workspace "odh-gitops" "GitOps installation source for RHOAI / ODH on OpenShift and xKS (RHOAI 3.7)" {
    model {
        admin = person "Platform Administrator" "Forks the rhoai-3.x branch, sets values/profiles and applies them"
        client = person "Inference Client" "Calls model serving and MaaS endpoints"

        odhGitops = softwareSystem "odh-gitops" "Kustomize layers and Helm charts that install the RHOAI/ODH operator, its dependency operators and platform CRs" {
            kustomize = container "Kustomize Layer" "components/operators, dependencies/operators, configurations: Namespace + OperatorGroup + Subscription and post-CRD operator CRs" "Kustomize"
            ocpChart = container "rhai-on-openshift-chart" "OLM-based chart: operator Subscription, tri-state dependency resolution, DSCI/DSC, KServe/MaaS Gateways, optional AI Grid" "Helm"
            xksChart = container "rhai-on-xks-chart" "Non-OLM chart: rhai-operator Deployment, RBAC, Platform CRD, cloud manager, vendored subcharts" "Helm"
            hooks = container "Helm Hook Jobs" "Create component CRs, KubernetesEngine CR and Gateways; migrate cert-manager; pre-delete cleanup" "Bash on ose-cli-rhel9"
            rhaiOperator = container "rhai-operator (xKS)" "opendatahub-operator image with ODH_PLATFORM_TYPE=XKS; reconciles Platform, KServe, AIGateway; conversion webhook 9443" "Go operator, deployed by chart"
            cloudManager = container "Cloud Manager Operator (xKS)" "AWS / Azure / CoreWeave; reconciles *KubernetesEngine, installs Gateway API, Sail, LWS, RHCL, rhai-ca" "Go operator, deployed by chart"
            praxis = container "Praxis Grid Gateways" "grid-gateway (consumer) and grid-provider-gateway (provider) for cross-site inference" "Rust proxy, upstream image"
            gridEnrollment = container "grid-enrollment" "Grid CA, site certificates, identity policy, ACM enrollment" "Helm subchart"
            gridDb = container "Grid Enrollment DB" "Enrollment records" "PostgreSQL 16" "Database"
            o11y = container "AI Grid Observability" "ACM Policy hub, ScrapeConfig + NetworkPolicy on spokes" "Helm subcharts"
        }

        argo = softwareSystem "ArgoCD / OpenShift GitOps" "GitOps delivery with sync waves" "External"
        k8sApi = softwareSystem "Kubernetes API" "OpenShift or AKS/EKS/CoreWeave control plane" "External"
        olm = softwareSystem "OLM" "Operator Lifecycle Manager and catalog sources" "External"
        rhods = softwareSystem "rhods-operator / opendatahub-operator" "RHOAI platform operator (OpenShift)" "Internal ODH"
        kserve = softwareSystem "KServe" "Model serving" "Internal ODH"
        maas = softwareSystem "AI Gateway / MaaS" "Models-as-a-Service ingress" "Internal ODH"
        platformMon = softwareSystem "Platform Monitoring" "data-science-collector, Prometheus" "Internal ODH"
        certManager = softwareSystem "cert-manager" "Certificates and rhai-ca-issuer" "External"
        rhcl = softwareSystem "Red Hat Connectivity Link" "Kuadrant, Authorino, Limitador, DNS" "External"
        istio = softwareSystem "Gateway API / Istio (Sail OSSM 3)" "Inference and MaaS Gateways" "External"
        depOps = softwareSystem "Dependency Operators" "Kueue, LWS, JobSet, COO, OTel, Tempo, Loki, KEDA, NFD, NVIDIA GPU, Agent Sandbox, MariaDB" "External"
        acm = softwareSystem "Red Hat ACM" "ManagedCluster enrollment, Policy-based o11y" "External"
        remoteGrid = softwareSystem "Remote AI Grid Sites" "Other clusters' grid gateways" "External"
        registry = softwareSystem "Container Registries" "registry.redhat.io, quay.io, ghcr.io" "External"
        oidc = softwareSystem "OIDC Issuer" "User authentication for xKS auth gateway" "External"
        konflux = softwareSystem "Konflux" "Chart validation and image rewrite" "External"

        admin -> argo "Configures Application source"
        admin -> odhGitops "Forks branch, sets values"
        argo -> odhGitops "Syncs manifests from" "HTTPS/443"
        argo -> k8sApi "Applies resources" "HTTPS/443, cluster-admin"
        kustomize -> k8sApi "Applies Subscriptions and operator CRs" "HTTPS/443"
        ocpChart -> k8sApi "Renders Subscriptions, DSCI, DSC, Gateways" "HTTPS/443"
        k8sApi -> olm "Resolves Subscriptions" "gRPC in-cluster"
        olm -> rhods "Installs"
        olm -> depOps "Installs"
        ocpChart -> rhods "Creates DSCI / DSC consumed by"
        ocpChart -> rhcl "Creates Kuadrant / Authorino CRs"
        ocpChart -> praxis "Deploys when aigateway.aiGrid=Managed"
        ocpChart -> gridEnrollment "Deploys"
        ocpChart -> o11y "Deploys"
        xksChart -> rhaiOperator "Deploys"
        xksChart -> cloudManager "Deploys"
        xksChart -> hooks "Runs"
        hooks -> k8sApi "Creates CRs and Gateways" "HTTPS/443, hook SA"
        rhaiOperator -> k8sApi "Reconciles" "HTTPS/443, SA token"
        k8sApi -> rhaiOperator "Calls /convert webhook" "HTTPS 443->9443, cert-manager TLS"
        cloudManager -> k8sApi "Installs managed dependencies" "HTTPS/443, SA token"
        cloudManager -> certManager "Creates rhai-ca, issuer, webhook cert"
        cloudManager -> istio "Installs Sail / Gateway API"
        rhaiOperator -> kserve "Manages KServe module"
        rhaiOperator -> maas "Manages AIGateway module"
        client -> istio "Inference requests" "HTTPS/443 (plaintext HTTP/80 also open on xKS)"
        istio -> kserve "Routes to predictors"
        maas -> praxis "Dials grid-gateway" "HTTPS 443->8443, service-ca TLS"
        praxis -> remoteGrid "Cross-site routing" "HTTPS/443 mTLS, SPIFFE"
        praxis -> istio "Provider forwards to openshift-ai-inference" "HTTPS/443, Bearer SA token"
        gridEnrollment -> gridDb "Stores enrollments" "PostgreSQL/5432, TLS verify-full"
        gridEnrollment -> acm "Enrolls ManagedClusters" "HTTPS/443"
        o11y -> acm "Federates metrics/logs via Policy"
        o11y -> platformMon "Scrapes data-science-collector" "HTTP/8890"
        platformMon -> praxis "Scrapes metrics" "HTTPS/9443, SA token"
        odhGitops -> registry "Pulls images" "HTTPS/443, rhai-pull-secret"
        odhGitops -> oidc "OIDC auth (xks-gateway)" "HTTPS/443"
        konflux -> odhGitops "Validates charts, rewrites images"
    }

    views {
        systemContext odhGitops "SystemContext" {
            include *
            autoLayout
        }

        container odhGitops "Containers" {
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
            element "Database" {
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
