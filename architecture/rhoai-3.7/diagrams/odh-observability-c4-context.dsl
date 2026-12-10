workspace "odh-observability (RHOAI 3.7)" {
    model {
        admin = person "Platform Administrator" "Configures the Monitoring CR (directly or via the platform operator)"
        dataScientist = person "Data Scientist / Tenant User" "Queries namespace-scoped metrics, traces and logs"

        odhObs = softwareSystem "odh-observability" "Operator reconciling the singleton Monitoring CR into the RHOAI observability stack" {
            manager = container "manager" "Reconciles Monitoring CR; serves metrics :8443, probes :8081" "Go, controller-runtime"
            webhook = container "Injector webhook" "Labels ServiceMonitor/PodMonitor in opted-in namespaces (:9443)" "Go mutating admission webhook"
            probe = container "AdmissionProbe" "Writes canary PodMonitor every 5 min" "Go runnable"
            nsProxy = container "data-science-prometheus-namespace-proxy" "kube-rbac-proxy + method-gate + prom-label-proxy" "Deployment"
            thanosProxy = container "data-science-thanos-querier-proxy" "Namespace lane :8443, admin lane :8444" "Deployment"
            clusterProxy = container "data-science-prometheus-cluster-proxy" "kube-rbac-proxy for cluster/node metrics" "Deployment"
            amProxy = container "data-science-alertmanager-proxy" "kube-rbac-proxy + method-gate" "Deployment"
            korrel8r = container "Korrel8r" "Signal correlation REST service" "HTTPS :8443"
            collector = container "data-science-collector" "OTLP ingest, scraping via TargetAllocator, exporters" "OpenTelemetryCollector CR"
            usageLogs = container "data-science-usage-logs" "MaaS usage-log pipeline" "OpenTelemetryCollector CR"
            monStack = container "Data Science Prometheus / Alertmanager / Thanos Querier" "Metrics storage and query" "MonitoringStack + ThanosQuerier CRs"
            perses = container "Perses" "Dashboards and datasource lanes" "Perses CRs"
        }

        k8s = softwareSystem "Kubernetes API Server" "Cluster API, TokenReview/SAR" "External"
        platformOp = softwareSystem "rhods-operator" "Platform operator; installs module and drives Monitoring CR" "Internal ODH"
        coo = softwareSystem "Cluster Observability Operator" "MonitoringStack, ThanosQuerier, Perses (RHOBS)" "External"
        tempoOp = softwareSystem "Tempo Operator" "TempoMonolithic / TempoStack" "External"
        otelOp = softwareSystem "OpenTelemetry Operator" "Collectors, TargetAllocator, Instrumentation" "External"
        lokiOp = softwareSystem "Loki Operator / Cluster Logging" "LokiStack, ClusterLogForwarder" "External"
        persesOp = softwareSystem "Perses Operator" "Dashboards and datasources" "External"
        certManager = softwareSystem "cert-manager" "Webhook and TargetAllocator mTLS certs" "External"
        olm = softwareSystem "OLM" "OperatorCondition / ClusterExtension for prerequisite detection" "External"
        ocpMon = softwareSystem "OpenShift Monitoring" "Prometheus k8s (federation source)" "External"
        dcgm = softwareSystem "NVIDIA DCGM exporter" "GPU metrics :9400" "External"
        objStore = softwareSystem "S3/GCS Object Storage" "Tempo trace storage" "External"
        customExp = softwareSystem "Custom OTel Exporters" "User-configured remote backends" "External"
        kserve = softwareSystem "KServe" "Inference services; OTLP sources" "Internal ODH"
        dashboard = softwareSystem "ODH Dashboard" "Observe UI via Perses datasources" "Internal ODH"
        maas = softwareSystem "Models-as-a-Service" "Consumes usage logs" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Trace export target" "Internal ODH"

        admin -> platformOp "Configures DataScienceCluster / monitoring"
        platformOp -> odhObs "Installs Helm chart, sets Monitoring CR spec"
        dataScientist -> thanosProxy "PromQL queries" "HTTPS/443 via Route, Bearer token"
        dashboard -> perses "Observe dashboards"
        perses -> thanosProxy "Datasource queries" "HTTPS/8443, 8444"

        manager -> k8s "Watch, SSA apply, GC, TLS profile" "HTTPS/6443"
        k8s -> webhook "AdmissionReview" "HTTPS/9443"
        probe -> k8s "Canary PodMonitor writes" "HTTPS/6443"
        manager -> olm "Detect prerequisite operators" "HTTPS/6443"
        manager -> coo "Creates MonitoringStack, ThanosQuerier"
        manager -> tempoOp "Creates TempoMonolithic/TempoStack"
        manager -> otelOp "Creates OpenTelemetryCollector, Instrumentation"
        manager -> lokiOp "Creates LokiStack, ClusterLogForwarder"
        manager -> persesOp "Creates Perses, datasources, dashboards"
        manager -> kserve "Lists InferenceService / LLMInferenceService" "HTTPS/6443"
        webhook -> certManager "Serving cert from"
        nsProxy -> k8s "TokenReview + SAR" "HTTPS/6443"
        thanosProxy -> k8s "TokenReview + SAR" "HTTPS/6443"
        thanosProxy -> monStack "Label-enforced queries" "HTTP(S)/10902"
        nsProxy -> monStack "Label-enforced queries"
        clusterProxy -> monStack "Cluster metrics"
        amProxy -> monStack "Alertmanager API"
        kserve -> collector "OTLP telemetry" "gRPC/HTTP 4317/4318 TLS"
        monStack -> collector "Scrapes exporters" "HTTPS 8889-8891"
        collector -> ocpMon "Federation" "HTTPS/9091"
        collector -> dcgm "GPU metrics scrape" "HTTP(S)/9400"
        collector -> customExp "Forward metrics/traces" "OTLP/HTTPS"
        collector -> mlflow "Trace export"
        collector -> objStore "Traces via Tempo" "HTTPS/443"
        maas -> usageLogs "Usage logs" "OTLP"
        korrel8r -> monStack "Correlates signals"
    }

    views {
        systemContext odhObs "SystemContext" {
            include *
            autoLayout
        }

        container odhObs "Containers" {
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
            element "Internal ODH" {
                background #7ed321
                color #000000
            }
        }
    }
}
