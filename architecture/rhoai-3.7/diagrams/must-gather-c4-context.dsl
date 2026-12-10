workspace {
    model {
        admin = person "Cluster Admin / Support Engineer" "Runs must-gather on demand to capture RHOAI/RHAII diagnostics"

        mustGather = softwareSystem "must-gather (odh-must-gather)" "On-demand Bash diagnostic image that collects RHOAI/RHAII namespaces, CRs, logs, Helm releases and cluster-scoped resources into a support bundle" {
            gather = container "gather entrypoint" "Detects distro, resolves namespaces, collects platform CRs, dispatches collectors in parallel" "Bash (gather.sh)"
            common = container "common.sh" "run_mustgather (oc adm inspect), get_all_namespace, collect_helm_releases, get_operator_ns" "Bash library"
            xksUtil = container "xks_util.sh" "detect_k8s_distro, kubectl_inspect / auto_discover_resources, run_k8sgather" "Bash library"
            collectors = container "Component collectors" "19 gather_<component>.sh scripts plus llm-d/* and llm-d/dependency/*" "Bash"
            clis = container "CLIs" "oc, kubectl 1.33.3, helm v4.1.4" "Go binaries"
            bundle = container "must-gather/ bundle" "Local directory of YAML and logs, copied out by oc rsync / kubectl cp" "Filesystem" "Datastore"

            gather -> collectors "Dispatches (parallel for COMPONENT=all)"
            gather -> xksUtil "Detects Kubernetes distribution"
            collectors -> common "OCP: oc adm inspect"
            collectors -> xksUtil "xKS: kubectl_inspect"
            common -> clis "Invokes"
            xksUtil -> clis "Invokes"
            gather -> bundle "Writes"
        }

        kubeApi = softwareSystem "Kubernetes / OpenShift API server" "Only data source (read-only get/list/watch, logs)" "External"
        ocAdm = softwareSystem "oc adm must-gather" "OpenShift must-gather framework (client side)" "External"
        registry = softwareSystem "registry.redhat.io" "Hosts odh-must-gather-rhel9 image" "External"
        konflux = softwareSystem "Konflux" "Hermetic multi-arch build pipeline" "External"

        rhodsOperator = softwareSystem "rhods-operator" "DSCI, DSC, components/services CRs, Subscription/CSV" "Internal RHOAI"
        kserve = softwareSystem "KServe / LLM-D / ModelExpress" "InferenceServices, LLMInferenceServices, InferencePools, LWS" "Internal RHOAI"
        aiGateway = softwareSystem "AI Gateway / MaaS / Kuadrant / Grid / Batch Gateway" "Gateway and MaaS CRs" "Internal RHOAI"
        otherComponents = softwareSystem "Other RHOAI components" "Pipelines, Workbenches, Dashboard, KubeRay, Kueue, Training, Model Registry, TrustyAI, Feast, MLflow, Spark, MCP Lifecycle, OGX, Data Connect Hub, OpenShell" "Internal RHOAI"
        infra = softwareSystem "Gateway API / Istio / cert-manager / Monitoring" "Infrastructure CRs and monitoring namespaces" "External"
        helm = softwareSystem "Helm releases (rhai-gitops)" "Release storage Secrets" "Internal RHOAI"

        admin -> ocAdm "Runs oc adm must-gather --image=..." "HTTPS/6443"
        admin -> kubeApi "xKS: applies Job, RBAC; kubectl cp bundle" "HTTPS/443"
        ocAdm -> mustGather "Starts pod running /usr/bin/gather, copies must-gather/ out"
        mustGather -> kubeApi "Reads resources, logs, Secrets" "HTTPS/443, SA token"
        clis -> kubeApi "Read-only get/list/watch, logs" "HTTPS/443 TLS DEFAULT:PQ"
        kubeApi -> registry "Kubelet image pull" "HTTPS/443"
        konflux -> registry "Publishes odh-must-gather-rhel9"
        mustGather -> rhodsOperator "Reads CRs, Subscription/CSV"
        mustGather -> kserve "Reads CRs, inspects namespaces"
        mustGather -> aiGateway "Reads CRs, inspects namespaces"
        mustGather -> otherComponents "Reads CRs, inspects namespaces"
        mustGather -> infra "Reads CRs"
        mustGather -> helm "helm get values/manifest"
    }

    views {
        systemContext mustGather "SystemContext" {
            include *
            autoLayout
        }

        container mustGather "Containers" {
            include *
            autoLayout
        }

        styles {
            element "External" {
                background #999999
            }
            element "Internal RHOAI" {
                background #7ed321
            }
            element "Datastore" {
                shape Cylinder
            }
        }
    }
}
