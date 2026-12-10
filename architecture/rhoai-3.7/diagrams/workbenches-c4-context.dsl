workspace "workbenches (RHOAI 3.7)" "Kubeflow Notebooks v2 Workspaces controller as deployed in RHOAI 3.7 (gateway mode)" {
    model {
        dataScientist = person "Data Scientist" "Creates Workspaces and uses notebook/IDE sessions in their project"
        platformAdmin = person "Platform Administrator" "Defines cluster-scoped WorkspaceKind templates"

        workbenches = softwareSystem "workbenches (Workspaces controller)" "Reconciles Workspace and WorkspaceKind CRs (kubeflow.org/v1beta1) into per-user StatefulSets exposed through the platform gateway" {
            controller = container "workspaces-controller" "controller-runtime manager hosting WorkspaceReconciler and WorkspaceKindReconciler, activity probes and culling; metrics on 8443/TCP" "Go 1.26.5, quay.io/rhoai/odh-workbenches-controller-rhel10"
            webhook = container "Validating webhooks" "vworkspace.kb.io and vworkspacekind.kb.io on 9443/TCP, failurePolicy=Fail" "Go, in-process"
            proxy = container "kube-rbac-proxy sidecar" "Per-workspace authn/authz proxy on 8443/TCP; SAR get workspaces/<name>" "odh-kube-rbac-proxy (injected)"
            ide = container "Workspace IDE pod" "JupyterLab, code-server or RStudio container listening on 127.0.0.1:<port>" "Workbench image (StatefulSet)"
            backend = container "workspaces-backend" "Upstream-only REST API /api/v1 on 4000/TCP; not built for RHOAI 3.7" "Go" "Upstream"
            frontend = container "workspaces-frontend" "Upstream-only Workspaces UI on 8080/TCP; not built for RHOAI 3.7" "React / nginx" "Upstream"
        }

        k8sApi = softwareSystem "Kubernetes API server" "CRUD/watch, pods/exec, TokenReview/SAR, APIServer TLS profile" "External"
        serviceCa = softwareSystem "OpenShift service-ca" "Issues serving certs and injects CA bundles" "External"
        prometheus = softwareSystem "Prometheus (platform monitoring)" "Scrapes controller metrics from monitoring namespaces" "External"
        gateway = softwareSystem "data-science-gateway" "Gateway API entry point in openshift-ingress; platform OAuth/OIDC" "Internal RHOAI"
        operator = softwareSystem "workbenches-operator / rhods-operator" "Applies overlays/gateway kustomize and substitutes images and namespace" "Internal RHOAI"
        dashboard = softwareSystem "RHOAI Dashboard" "User-facing Workspace management (inferred consumer)" "Internal RHOAI"
        images = softwareSystem "Workbench images" "JupyterLab, code-server, RStudio images referenced by WorkspaceKind" "Internal RHOAI"

        dataScientist -> dashboard "Manages workspaces"
        dataScientist -> k8sApi "Creates Workspace CRs" "HTTPS/6443, Bearer token"
        dataScientist -> gateway "Opens IDE at /workspace/connect/<ns>/<name>/<port-id>/" "HTTPS/443"
        platformAdmin -> k8sApi "Creates WorkspaceKind CRs" "HTTPS/6443"
        dashboard -> k8sApi "Creates/reads Workspace CRs" "HTTPS/6443"
        operator -> controller "Deploys and configures"

        k8sApi -> webhook "Admission review" "HTTPS 443->9443, service-CA TLS"
        controller -> k8sApi "Reconciles StatefulSet, Services, SA, RoleBindings, ClusterRoleBinding, HTTPRoute, ReferenceGrant; pods/exec probes" "HTTPS/6443, SA token"
        controller -> ide "Jupyter activity probe /api/status" "HTTP (plaintext)"
        controller -> proxy "Injects as sidecar and generates SAR config"
        gateway -> proxy "Routes workspace traffic via HTTPRoute" "HTTPS/8443, service-CA TLS"
        proxy -> k8sApi "TokenReview + SubjectAccessReview" "HTTPS/6443"
        proxy -> ide "Forwards authorized requests" "HTTP loopback"
        ide -> images "Runs"
        serviceCa -> controller "Webhook and metrics serving certs"
        serviceCa -> proxy "Per-workspace proxy TLS secret"
        prometheus -> controller "Scrapes /metrics" "HTTPS/8443, Bearer + TokenReview/SAR"
        frontend -> backend "REST calls" "HTTP(S)/4000"
        backend -> k8sApi "Resource operations on behalf of users" "HTTPS/6443"
    }

    views {
        systemContext workbenches "SystemContext" {
            include *
            autoLayout
        }

        container workbenches "Containers" {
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
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
            element "Upstream" {
                background #e8e8e8
                color #000000
                border dashed
            }
        }
    }
}
