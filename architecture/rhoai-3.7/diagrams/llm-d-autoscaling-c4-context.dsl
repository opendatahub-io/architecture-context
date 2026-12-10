workspace {
    model {
        operator = person "Platform Operator" "Applies KEDA blueprints and runs the scaling advisor"

        autoscaling = softwareSystem "llm-d-autoscaling" "KEDA scaling blueprints, evaluation test bed, scaling advisor, and deprecated WVA controller" {
            blueprints = container "KEDA scaling blueprints" "Recommended (guides/) and staged per-role prefill/decode ScaledObject specs" "YAML/Jinja2"
            testbed = container "Benchmark test bed" "Deploys scenarios and captures replica, trigger, latency and throughput evidence" "Python/shell on llm-d-benchmark"
            advisor = container "scaling-advisor" "Read-only replay of KEDA templates against Prometheus history; dashboard on 127.0.0.1:8787" "Python stdlib CLI"
            kindEmu = container "Kind GPU emulator" "Multi-node Kind clusters with emulated GPUs" "Shell"
            wva = container "WVA controller-manager (legacy)" "Deprecated GPU-aware autoscaler publishing wva_* gauges; scale-from-zero and experimental Coordinator" "Go controller-runtime" "Deprecated"
        }

        keda = softwareSystem "KEDA / Custom Metrics Autoscaler" "Executes scaling via managed HPA" "External"
        prometheus = softwareSystem "Prometheus / Thanos Querier" "Metrics backend for triggers, WVA and advisor" "External"
        k8sApi = softwareSystem "Kubernetes API" "Cluster control plane" "External"
        benchmark = softwareSystem "llm-d-benchmark" "Scenario standup and load harness" "External"
        epp = softwareSystem "llm-d EPP / InferencePool" "Endpoint picker exposing queue and token metrics" "Internal ODH"
        vllm = softwareSystem "vLLM model servers" "Prefill/decode Deployments exposing vllm:* metrics" "Internal ODH"
        lws = softwareSystem "LeaderWorkerSet" "Multi-node model-server scale targets" "External"

        operator -> blueprints "Applies"
        operator -> advisor "Runs on workstation" "HTTP/8787 loopback"
        testbed -> blueprints "Evaluates"
        testbed -> benchmark "Uses harness"
        testbed -> kindEmu "Uses test clusters"
        advisor -> k8sApi "Discovers InferencePools, Deployments, ScaledObjects via kubectl" "HTTPS/6443"
        advisor -> prometheus "Reads trigger history" "HTTPS (service proxy or Route)"

        blueprints -> keda "Defines ScaledObjects for"
        keda -> prometheus "Queries triggers" "HTTP/9090 (blueprint default)"
        keda -> k8sApi "Scales Deployments" "HTTPS/6443"
        prometheus -> vllm "Scrapes vllm:* metrics" "HTTP"
        prometheus -> epp "Scrapes metrics" "HTTP"

        wva -> k8sApi "Watches, scale updates, HPA/ScaledObject patches" "HTTPS/6443"
        wva -> prometheus "Saturation queries" "HTTPS/9090 or 9091"
        wva -> epp "Scrapes /metrics with bearer token" "HTTP"
        wva -> lws "Updates scale subresource" "Kubernetes API"
        prometheus -> wva "Scrapes wva_desired_replicas" "HTTPS/8443"
        keda -> wva "Consumes wva_* gauges via Prometheus"
    }

    views {
        systemContext autoscaling "SystemContext" {
            include *
            autoLayout
        }

        container autoscaling "Containers" {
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
            element "Deprecated" {
                background #cccccc
                border dashed
            }
        }
    }
}
