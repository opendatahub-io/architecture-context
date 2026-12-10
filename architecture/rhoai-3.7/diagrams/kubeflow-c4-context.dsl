workspace {
    model {
        user = person "Data Scientist" "Launches and uses Jupyter workbenches"

        kubeflow = softwareSystem "Kubeflow Notebook Controllers" "Reconciles Notebook CRs into running, authenticated, network-isolated workbenches" {
            kfController = container "odh-kf-notebook-controller" "Upstream reconciler: Notebook to StatefulSet + Service; idle culling; CRD conversion" "Go, controller-runtime"
            odhController = container "odh-notebook-controller" "RHOAI reconciler: HTTPRoute, ReferenceGrant, NetworkPolicies, RBAC, kube-rbac-proxy resources, DSP secret, MLflow RoleBinding" "Go, controller-runtime"
            webhook = container "ODH Admission Webhooks" "Mutating (sidecar, CA, proxy env, Elyra/Feast/MLflow, ImageStream) and validating (pod-spec security)" "Go, HTTPS 8443"
            sidecar = container "kube-rbac-proxy sidecar" "Injected per notebook; TLS 8443; SubjectAccessReview get notebooks/<name>" "Go"
            jupyter = container "Notebook Pod (Jupyter)" "User workbench on 127.0.0.1:8888" "Workbench image"
        }

        dashboard = softwareSystem "ODH Dashboard" "Workbench UI; creates Notebook CRs" "Internal ODH"
        operator = softwareSystem "rhods-operator" "Deploys and configures both controllers" "Internal ODH"
        gateway = softwareSystem "data-science-gateway" "Platform Gateway API ingress (openshift-ingress)" "Internal ODH"
        dspo = softwareSystem "Data Science Pipelines Operator" "DSPA providing pipeline endpoint and S3 credentials" "Internal ODH"
        mlflow = softwareSystem "MLflow Operator" "Experiment tracking" "Internal ODH"
        feast = softwareSystem "Feast" "Feature store client config" "Internal ODH"
        serviceCa = softwareSystem "OpenShift service-ca" "Issues serving certificates" "External"
        k8s = softwareSystem "Kubernetes / OpenShift API" "API server, APIServer TLS profile, Proxy, ImageStreams, Routes" "External"
        monitoring = softwareSystem "OpenShift Monitoring" "Prometheus scraping" "External"

        user -> dashboard "Creates workbench"
        user -> gateway "Opens workbench" "HTTPS/443 OAuth/OIDC"
        dashboard -> k8s "Creates Notebook CR" "HTTPS/6443"
        operator -> kubeflow "Deploys kustomize overlays"
        k8s -> webhook "Admission review" "HTTPS/443->8443"
        kfController -> k8s "Reconciles StatefulSets, Services" "HTTPS/6443"
        odhController -> k8s "Reconciles routes, policies, RBAC, secrets" "HTTPS/6443"
        kfController -> jupyter "Culler polls /api/kernels" "HTTP/80->8888 plaintext"
        gateway -> sidecar "Routes /notebook/<ns>/<name>" "HTTPS/8443"
        sidecar -> k8s "TokenReview + SubjectAccessReview" "HTTPS/6443"
        sidecar -> jupyter "Proxies with X-Auth-Request headers" "HTTP/8888 loopback"
        odhController -> gateway "Creates HTTPRoutes attached to Gateway"
        odhController -> dspo "Reads DSPA and S3 credentials"
        odhController -> mlflow "Binds notebook SA to MLflow ClusterRole"
        webhook -> feast "Mounts Feast ConfigMap"
        kubeflow -> serviceCa "Uses serving certs"
        monitoring -> kubeflow "Scrapes metrics" "HTTPS/8443 Bearer+SAR"
    }

    views {
        systemContext kubeflow "SystemContext" {
            include *
            autoLayout
        }

        container kubeflow "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
