workspace {
    model {
        user = person "Data Scientist" "Creates and updates workbenches (Notebooks) via the dashboard or kubectl"
        admin = person "Platform Admin" "Manages RHOAI installation via DataScienceCluster"

        wbo = softwareSystem "workbenches-operator" "RHOAI module operator: reconciles the Workbenches CR to deploy the notebook stack and serves Notebook mutating webhooks" {
            manager = container "manager" "Single process hosting reconciler, webhook server, TLS ensurer and TLS profile watcher" "Go, controller-runtime v0.23.3"
            reconciler = container "WorkbenchesReconciler" "Renders baked kustomize manifests, SSA-applies operands, label-based GC, writes status" "Go Controller"
            connWebhook = container "NotebookWebhook" "/workbenches-connection-notebook: validates and injects connection Secrets (user SAR)" "Mutating Webhook, 9443/TCP HTTPS"
            hwpWebhook = container "Hardware profile Injector" "/workbenches-hardware-profile: applies HardwareProfile resources, scheduling, Kueue label, DRA claims" "Mutating Webhook, 9443/TCP HTTPS"
            tlsEnsurer = container "Webhook TLS Ensurer" "Detects service-CA / cert-manager / none and configures webhook TLS (30s)" "Go Runnable"
            tlsWatcher = container "SecurityProfileWatcher" "Applies cluster TLS profile; restarts pod on change" "Go Watcher"
        }

        orchestrator = softwareSystem "rhods-operator" "Platform orchestrator: renders Helm chart, creates default-workbenches, projects platform facts" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API Server" "Cluster API, admission, RBAC" "External"
        serviceCA = softwareSystem "OpenShift service-CA" "Issues webhook serving cert and injects CA bundle" "External"
        certManager = softwareSystem "cert-manager" "Fallback webhook TLS on non-OpenShift clusters" "External"
        apiServerCfg = softwareSystem "OpenShift APIServer config" "Cluster TLS security profile and adherence policy" "External"
        prometheus = softwareSystem "Prometheus" "Scrapes operator metrics on 8443" "External"
        hwp = softwareSystem "HardwareProfile" "infrastructure.opendatahub.io/v1 hardware settings" "Internal RHOAI"
        kueue = softwareSystem "Kueue" "LocalQueue admission for Notebooks" "Internal RHOAI"
        notebookControllers = softwareSystem "Notebook Controllers" "kf-notebook-controller and odh-notebook-controller (operands)" "Internal RHOAI"
        notebookImages = softwareSystem "Workbench ImageStreams" "notebooks image catalog (operand)" "Internal RHOAI"
        workspaces = softwareSystem "workspaces-controller" "Workbenches v2 (optional operand)" "Internal RHOAI"
        gateway = softwareSystem "data-science-gateway" "Gateway API ingress; source of gatewayDomain and ingresses" "Internal RHOAI"

        admin -> orchestrator "Configures DataScienceCluster"
        user -> k8s "Creates/updates Notebook" "HTTPS/6443"
        orchestrator -> wbo "Renders Helm chart; creates and projects Workbenches CR spec" "HTTPS/6443 via API"
        gateway -> orchestrator "Provides gatewayDomain / ingresses"
        k8s -> connWebhook "AdmissionReview" "HTTPS 443→9443/TCP"
        k8s -> hwpWebhook "AdmissionReview" "HTTPS 443→9443/TCP"
        reconciler -> k8s "SSA apply, GC, watches, status" "HTTPS/6443 SA token"
        connWebhook -> k8s "GET Secret, CREATE SubjectAccessReview" "HTTPS/6443"
        hwpWebhook -> k8s "GET HardwareProfile / ResourceClaimTemplate, CREATE Event" "HTTPS/6443"
        hwpWebhook -> hwp "Reads profiles"
        hwpWebhook -> kueue "Sets kueue.x-k8s.io/queue-name"
        tlsEnsurer -> serviceCA "Annotates Service + MWC for cert / CA bundle"
        tlsEnsurer -> certManager "Creates ClusterIssuer + Certificate (fallback)"
        tlsWatcher -> apiServerCfg "Reads/watches TLS profile" "HTTPS/6443"
        prometheus -> manager "Scrapes /metrics" "HTTPS/8443 TokenReview+SAR"
        manager -> reconciler "Hosts"
        manager -> connWebhook "Hosts"
        manager -> hwpWebhook "Hosts"
        manager -> tlsEnsurer "Hosts"
        manager -> tlsWatcher "Hosts"
        wbo -> notebookControllers "Deploys and lifecycle-manages"
        wbo -> notebookImages "Deploys ImageStreams"
        wbo -> workspaces "Deploys when workbenchesV2 Managed"
    }

    views {
        systemContext wbo "SystemContext" {
            include *
            autoLayout
        }

        container wbo "Containers" {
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
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape person
            }
        }
    }
}
