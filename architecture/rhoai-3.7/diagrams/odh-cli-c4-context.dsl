workspace "odh-cli" "C4 model for odh-cli (rhai-cli) in RHOAI 3.7" {
    model {
        admin = person "Cluster Admin" "Lints, backs up and migrates RHOAI installations before upgrades"
        aiAgent = person "AI Agent" "Local MCP client driving CLI tools (hidden mcp command)"

        odhCli = softwareSystem "odh-cli (rhai-cli)" "kubectl-plugin style Go CLI for pre-upgrade lint, backup and migration of ODH/RHOAI" {
            rootCmd = container "Root Command" "Cobra root wiring kubectl config flags and subcommands (cmd/main.go)" "Go / Cobra / cli-runtime"
            lint = container "lint" "Pre-upgrade compatibility checks against --target-version" "Go"
            migrate = container "migrate" "Phased prepare/run upgrade migration actions with dry-run and confirmation" "Go"
            backup = container "backup (hidden)" "Exports workloads and dependent ConfigMaps/PVCs/Secrets to YAML" "Go"
            deps = container "deps (hidden)" "Checks/installs operator dependencies via OLM using embedded odh-gitops manifest" "Go"
            status = container "status / diagnose / events / logs / get / api (hidden)" "Cluster health, failure classification, inspection" "Go"
            mcp = container "mcp serve (hidden)" "Exposes 12 CLI tools over stdio or SSE on 127.0.0.1:8080, no auth" "Go / mcp-go"
            clients = container "Kubernetes client layer" "Dynamic, discovery, typed, OLM and controller-runtime clients; ~75 GVRs" "Go / client-go"
            image = container "rhai-cli container image" "quay.io/rhoai/odh-cli-rhel10 on ose-cli-rhel9, ENTRYPOINT /opt/rhai-cli/bin/rhai-cli" "Container"
        }

        kubeApi = softwareSystem "Kubernetes / OpenShift API" "Cluster API server enforcing RBAC for the caller identity" "External"
        github = softwareSystem "raw.githubusercontent.com (odh-gitops)" "Source of operator dependency manifest" "External"
        localFs = softwareSystem "Local Filesystem" "Backup and migration artifacts (/tmp/rhoai-upgrade-backup, --output-dir)" "External"

        odhOperator = softwareSystem "opendatahub-operator" "DSC/DSCI CRs; Go libs clusterhealth, failureclassifier, mcptools" "Internal ODH"
        platformUtils = softwareSystem "odh-platform-utilities" "Platform detection, OLM state, manifest helpers (Go library)" "Internal ODH"
        olm = softwareSystem "Operator Lifecycle Manager" "Subscription/CSV/OperatorGroup APIs" "External"
        trustyai = softwareSystem "TrustyAI service" "Metrics/data backup and restore via Route REST" "Internal ODH"
        workloads = softwareSystem "Platform workloads" "KServe/ModelMesh/Knative, Kueue/RHBOK, Ray, Kubeflow Trainer, DSPA, Notebooks, LlamaStack, Model Registry, Feast" "Internal ODH"

        admin -> odhCli "Runs lint/migrate via kubectl plugin or podman container"
        aiAgent -> mcp "Invokes tools" "MCP stdio or HTTP SSE/8080 (loopback, no auth)"
        admin -> rootCmd "Invokes commands"
        rootCmd -> lint "Dispatches"
        rootCmd -> migrate "Dispatches"
        rootCmd -> backup "Dispatches"
        rootCmd -> deps "Dispatches"
        rootCmd -> status "Dispatches"
        rootCmd -> mcp "Dispatches"
        lint -> clients "Uses"
        migrate -> clients "Uses"
        backup -> clients "Uses"
        deps -> clients "Uses"
        status -> clients "Uses"

        clients -> kubeApi "Resource CRUD, SSAR, logs" "HTTPS/WSS 6443, TLS 1.2+, kubeconfig credentials"
        migrate -> trustyai "Metrics restore" "HTTPS/443, Bearer token, TLS verification disabled"
        deps -> github "Optional manifest refresh (deps --refresh)" "HTTPS/443, no auth"
        backup -> localFs "Writes YAML incl. unredacted Secrets (0644)"
        migrate -> localFs "Writes backup artifacts"
        status -> odhOperator "Uses health/classification libraries" "Go library"
        mcp -> odhOperator "Uses mcptools" "Go library"
        deps -> platformUtils "Uses platform helpers" "Go library"

        odhCli -> kubeApi "All resource operations" "HTTPS/6443"
        odhCli -> odhOperator "Reads/patches DSC and DSCI" "via Kubernetes API"
        odhCli -> olm "Installs/checks operator dependencies" "via Kubernetes API"
        odhCli -> workloads "Lints and migrates CRs" "via Kubernetes API"
        odhCli -> trustyai "Metrics restore" "HTTPS/443"
        odhCli -> github "Manifest refresh" "HTTPS/443"
        odhCli -> platformUtils "Go library"
    }

    views {
        systemContext odhCli "SystemContext" {
            include *
            autoLayout
        }

        container odhCli "Containers" {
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
                background #7fb3e8
            }
            element "External" {
                background #999999
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
