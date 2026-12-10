workspace "notebooks-pz" "RHOAI 3.7 workbench and pipeline runtime images (IBM Power/Z line)" {
    model {
        user = person "Data Scientist" "Opens workbenches and authors pipelines"
        admin = person "Platform Admin" "Installs RHOAI; may opt in to baseline images"

        notebooks = softwareSystem "notebooks-pz" "Builds RHOAI workbench and Elyra/AI Pipelines runtime images and publishes ImageStream manifests" {
            jupyter = container "JupyterLab workbench images" "minimal, datascience, pytorch, pytorch+llmcompressor, tensorflow, spyre; JupyterLab on 8888/TCP" "Container image, Python 3.12"
            universal = container "jupyter-universal image" "Dual-mode workbench or Elyra runtime via entrypoint-universal.sh" "Container image, Python 3.12"
            codeserver = container "code-server workbench images" "nginx 8888, code-server 8787 (--auth none), httpd CGI 8080" "Container image, Node/nginx/httpd"
            checode = container "che-code workbench image" "nginx 8888, Dev Spaces che-code on 127.0.0.1:3100" "Container image, Node/nginx"
            runtimes = container "Pipeline runtime images" "Elyra / AI Pipelines step executors; no ENTRYPOINT" "Container image, Python 3.12"
            manifests = container "ImageStream manifests" "25 ImageStreams plus notebook-image-params and notebook-image-commithash ConfigMaps" "Kustomize"
            buildinputs = container "buildinputs" "Computes Dockerfile build inputs for CI change detection (build only)" "Go CLI"
        }

        operator = softwareSystem "rhods-operator" "Applies manifests and patches RELATED_IMAGE_* params" "Internal RHOAI"
        controller = softwareSystem "Notebook Controller" "Runs Notebook CR pods; injects kube-rbac-proxy, HTTPRoute, NetworkPolicy, culler" "Internal RHOAI"
        dashboard = softwareSystem "ODH Dashboard" "Workbench image picker from ImageStream annotations" "Internal RHOAI"
        dsp = softwareSystem "Data Science Pipelines" "Pipeline API (8443/TCP) and Argo step execution" "Internal RHOAI"
        dw = softwareSystem "Distributed Workloads" "CodeFlare / Ray / Training (SDKs in image)" "Internal RHOAI"
        gateway = softwareSystem "Platform Gateway" "HTTPS ingress with OAuth/OIDC" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "Cluster API (443/TCP)" "External"

        aipcc = softwareSystem "AIPCC base images" "quay.io/aipcc/base-images/*-el9.8 (cpu, cuda, rocm, spyre)" "External"
        rhaiIndex = softwareSystem "RHEL AI PyPI index" "packages.redhat.com/api/pypi/public-rhai" "External"
        devspaces = softwareSystem "Dev Spaces che-code" "registry.redhat.io/devspaces/code-rhel9:3.30" "External"
        konflux = softwareSystem "Konflux" "Hermetic multi-arch Tekton builds (konflux-central)" "External"
        s3 = softwareSystem "S3 object storage" "Pipeline artifacts and data connections" "External"
        internet = softwareSystem "Git / PyPI / Hugging Face" "User-initiated egress" "External"

        user -> gateway "Opens workbench" "HTTPS/443"
        gateway -> controller "Routes via kube-rbac-proxy" "HTTPS/8443"
        controller -> jupyter "Runs as Notebook pod" "HTTP/8888 pod-local"
        controller -> codeserver "Runs as Notebook pod" "HTTP/8888 pod-local"
        admin -> operator "Installs RHOAI"
        operator -> manifests "Applies and patches"
        dashboard -> manifests "Reads notebook annotations"
        jupyter -> dsp "Submits pipelines (Elyra/Kale/KFP)" "HTTPS/8443 Bearer"
        dsp -> runtimes "Runs pipeline steps"
        dsp -> universal "Runs in runtime mode"
        runtimes -> s3 "bootstrapper.py inputs/outputs" "HTTPS/443 AWS keys / web identity"
        jupyter -> k8s "oc, SDKs" "HTTPS/443 Pod SA token"
        jupyter -> dw "codeflare-sdk / Ray client"
        jupyter -> internet "git, pip, models" "HTTPS/443"
        aipcc -> notebooks "Base images (FROM)"
        rhaiIndex -> notebooks "Locked wheels"
        devspaces -> checode "Base image (FROM)"
        konflux -> notebooks "Builds images (hermetic)"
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
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #4a90e2
                color #ffffff
            }
            element "Person" {
                shape person
                background #08427b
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
