workspace "spark-operator (RHOAI 3.7)" "Generated from architecture/rhoai-3.7/spark-operator.md" {
    model {
        dataScientist = person "Data Scientist" "Submits SparkApplications / SparkConnect sessions in job namespaces"
        platformAdmin = person "Platform Admin" "Enables Spark Operator via the platform DataScienceCluster"

        sparkOperator = softwareSystem "Spark Operator" "Runs Apache Spark workloads (SparkApplication, ScheduledSparkApplication, SparkConnect) on RHOAI" {
            module = container "spark-operator-module" "Reconciles SparkOperator CR, renders config/overlays/rhoai, SSA-deploys workload operator, reports status" "Go controller-runtime (odh-spark-operator-module-rhel9)"
            controller = container "spark-operator-controller" "Reconciles Spark CRs, runs in-pod spark-submit, manages driver/executor pods, UI Services, PDBs, operand NetworkPolicies" "Go + Java 17 / PySpark 4.2.1 (odh-spark-operator-rhel9)"
            webhook = container "spark-operator-webhook" "Mutating/validating admission for Spark CRs and pods; self-signed cert + CA bundle injection" "Go webhook server, 9443/TCP"
            webhookSecret = container "spark-operator-webhook-certs" "Self-signed CA + server cert (RSA-2048, 10y)" "Kubernetes Secret" "Datastore"
            sparkPods = container "Spark driver / executor pods" "User Spark workloads created via spark-submit" "Operand pods in job namespaces" "Operand"
            sparkConnectServer = container "SparkConnect server" "Long-running Spark Connect server, gRPC 15002" "Operand pod in job namespaces" "Operand"
        }

        platformOperator = softwareSystem "rhods-operator / opendatahub-operator" "Platform orchestrator; creates SparkOperator CR and deploys module with env" "Internal ODH"
        k8sApi = softwareSystem "Kubernetes API Server" "Control plane, RBAC, admission" "External"
        ocpConfig = softwareSystem "OpenShift config API" "apiservers.config.openshift.io/cluster TLS profile" "External"
        serviceCA = softwareSystem "OpenShift service-CA" "Issues metrics serving certificates" "External"
        monitoring = softwareSystem "OpenShift Monitoring" "Prometheus scraping via PodMonitor" "Internal ODH"
        workbenches = softwareSystem "ODH Workbenches" "Notebook pods with PySpark Connect client" "Internal ODH"
        pipelines = softwareSystem "Data Science Pipelines / Kubeflow SDK" "Submits SparkApplications" "Internal ODH"
        depSources = softwareSystem "User dependency URLs / object stores" "Spark jars, Python deps, data" "External"
        restSubmitter = softwareSystem "Spark REST submitter" "Optional remote submission service (disabled by default)" "External"
        batchSchedulers = softwareSystem "Volcano / scheduler-plugins" "Optional gang scheduling" "External"

        platformAdmin -> platformOperator "Enables Spark Operator"
        platformOperator -> module "Deploys and injects APPLICATIONS_NAMESPACE, RELATED_IMAGE_*"
        platformOperator -> k8sApi "Creates SparkOperator/default-sparkoperator" "HTTPS/6443"
        module -> k8sApi "Watches SparkOperator; SSA-applies CRDs, RBAC, Deployments, webhooks" "HTTPS/6443"
        module -> controller "Deploys and configures"
        module -> webhook "Deploys; sets namespaceSelector to jobNamespaces"

        dataScientist -> k8sApi "Creates SparkApplication / SparkConnect" "HTTPS/6443"
        pipelines -> k8sApi "Creates SparkApplication" "HTTPS/6443"
        k8sApi -> webhook "Admission callbacks" "HTTPS 443->9443"
        controller -> k8sApi "Watches CRs, creates pods/services/configmaps" "HTTPS/6443"
        controller -> sparkPods "Creates via spark-submit"
        controller -> sparkConnectServer "Creates server pod + Service"
        controller -> depSources "Resolves dependencies (allow-all egress)" "HTTP/HTTPS"
        controller -> restSubmitter "Optional remote submission" "HTTPS/mTLS"
        controller -> ocpConfig "Reads TLS profile" "HTTPS/6443"
        controller -> batchSchedulers "Optional PodGroups" "HTTPS/6443"
        webhook -> webhookSecret "Stores/reads serving cert"
        webhook -> ocpConfig "Reads TLS profile" "HTTPS/6443"
        webhook -> k8sApi "Patches CA bundle into webhook configs" "HTTPS/6443"
        sparkPods -> k8sApi "Driver creates executors" "HTTPS/6443"
        workbenches -> sparkConnectServer "Spark Connect sessions (no TLS, no auth)" "gRPC/15002"
        monitoring -> controller "Scrapes /metrics (no authn)" "HTTPS/8080"
        monitoring -> webhook "Scrapes /metrics (no authn)" "HTTPS/8080"
        serviceCA -> controller "Metrics serving cert"
        serviceCA -> webhook "Metrics serving cert"
    }

    views {
        systemContext sparkOperator "SystemContext" {
            include *
            autoLayout
        }

        container sparkOperator "Containers" {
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
                background #4a90e2
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal ODH" {
                background #7ed321
                color #000000
            }
            element "Operand" {
                background #d5e8d4
                color #000000
            }
            element "Datastore" {
                shape cylinder
                background #f8cecc
                color #000000
            }
        }
    }
}
