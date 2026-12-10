workspace "RHOAI 3.7 notebooks" "Workbench and pipeline-runtime images built from the notebooks repository" {
    model {
        dataScientist = person "Data Scientist" "Launches workbenches from the dashboard and runs Elyra pipelines"
        admin = person "Platform Admin" "Installs RHOAI and optionally applies the baseline ImageStream overlay"

        notebooks = softwareSystem "Notebooks (Workbench Images)" "Jupyter, code-server and pipeline-runtime container images published as annotated OpenShift ImageStreams" {
            jupyter = container "Jupyter workbench images" "JupyterLab 4.x on port 8888; minimal, datascience, pytorch, pytorch+llmcompressor, tensorflow flavors" "Python 3.12, JupyterLab, Bash"
            universal = container "Universal image" "Dual-mode: JupyterLab workbench or Elyra bootstrapper.py pipeline runtime from one digest" "Python 3.12, Bash"
            codeserver = container "code-server workbench images" "nginx :8888, code-server :8787 (--auth none), httpd :8080 culler CGI" "code-server, nginx, Apache httpd"
            runtimes = container "Pipeline runtime images" "Headless Elyra/KFP node execution via bootstrapper.py" "Python 3.12"
            checode = container "che-code workbench" "In development; no RHOAI pipeline or ImageStream on rhoai-3.7" "Dev Spaces che-code, nginx" "InDevelopment"
            manifests = container "manifests/rhoai/base" "21 ImageStreams plus notebook-image-params and notebook-image-commithash ConfigMaps" "Kustomize"
        }

        operator = softwareSystem "RHOAI Operator" "Workbenches component; applies notebooks kustomize manifests" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "Image catalog from ImageStream annotations; injects NOTEBOOK_ARGS" "Internal RHOAI"
        notebookController = softwareSystem "ODH Notebook Controller" "Notebook CR to StatefulSet; injects kube-rbac-proxy, CA bundle, Elyra runtime ConfigMap, DSPA secret; culls idle workbenches" "Internal RHOAI"
        gateway = softwareSystem "Data-science Gateway" "Platform gateway; HTTPRoute per workbench, edge TLS, re-encrypt to 8443" "Internal RHOAI"
        dsp = softwareSystem "Data Science Pipelines" "KFP/Argo pipeline API and execution" "Internal RHOAI"
        codeflare = softwareSystem "CodeFlare / KubeRay" "Ray cluster management from notebooks" "Internal RHOAI"
        trainer = softwareSystem "Kubeflow Trainer / distributed-workloads" "Reuses the universal image" "Internal RHOAI"
        clients = softwareSystem "Model Registry, MLflow, Feast" "Optional SDK client integrations shipped in images" "Internal RHOAI"

        k8s = softwareSystem "Kubernetes / OpenShift API" "ImageStreams, ConfigMaps, user workloads" "External"
        s3 = softwareSystem "S3-compatible Object Storage" "Pipeline artifacts and user data" "External"
        registry = softwareSystem "registry.redhat.io" "Released rhoai workbench images" "External"
        konflux = softwareSystem "Konflux" "Hermetic multi-arch Tekton builds (15 push pipelines)" "External"
        aipcc = softwareSystem "AIPCC Base Images and RHEL AI PyPI" "Digest-pinned RHEL 9.8 accelerator bases; packages.redhat.com public-rhai index" "External"
        publicIdx = softwareSystem "Public package indexes / Git hosts" "User-initiated pip install and git clone" "External"

        dataScientist -> gateway "Opens workbench" "HTTPS/443"
        gateway -> notebookController "Routes created by" "HTTPRoute"
        gateway -> jupyter "Proxies via kube-rbac-proxy sidecar" "HTTPS/8443 -> HTTP/8888"
        gateway -> codeserver "Proxies via kube-rbac-proxy sidecar" "HTTPS/8443 -> HTTP/8888"
        admin -> operator "Installs RHOAI"
        admin -> manifests "Optionally applies baseline overlay" "kustomize"

        operator -> manifests "Applies" "kustomize / HTTPS 6443"
        dashboard -> manifests "Discovers images from opendatahub.io/* annotations" "HTTPS/6443"
        notebookController -> jupyter "Launches as StatefulSet; culls via /api/kernels/" "HTTP/8888"
        notebookController -> codeserver "Launches as StatefulSet; culls via /api/kernels/" "HTTP/8888"
        notebookController -> universal "Launches in workbench mode" "HTTP/8888"

        jupyter -> dsp "Submits pipelines (Elyra / KFP)" "HTTPS/8443, Bearer"
        jupyter -> s3 "Uploads pipeline artifacts, user data" "HTTPS/443, AWS keys"
        jupyter -> k8s "oc / kubernetes clients" "HTTPS/6443"
        jupyter -> codeflare "Manages Ray clusters" "SDK"
        jupyter -> clients "SDK calls"
        jupyter -> publicIdx "pip install, git clone" "HTTPS/443"
        dsp -> runtimes "Runs pipeline nodes" "Argo pod"
        dsp -> universal "Runs pipeline nodes in runtime mode" "Argo pod"
        runtimes -> s3 "Get inputs / put outputs (bootstrapper.py)" "HTTPS/443 or HTTP"
        universal -> s3 "Get inputs / put outputs (bootstrapper.py)" "HTTPS/443 or HTTP"
        trainer -> universal "Reuses image"

        k8s -> registry "Imports ImageStream tags" "HTTPS/443, pull secret"
        konflux -> registry "Publishes released images" "via quay.io/rhoai"
        konflux -> aipcc "Builds from base images and prefetched wheels" "Hermeto"
    }

    views {
        systemContext notebooks "SystemContext" {
            include *
            autoLayout
        }

        container notebooks "Containers" {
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
            element "InDevelopment" {
                background #cccccc
                color #000000
                border dashed
            }
        }
    }
}
