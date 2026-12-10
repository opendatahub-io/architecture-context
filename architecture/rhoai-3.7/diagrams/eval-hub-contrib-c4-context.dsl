workspace "eval-hub-contrib (RHOAI 3.7)" "Evaluation-framework adapter images launched by TrustyAI EvalHub as Kubernetes Jobs" {
    model {
        user = person "Data Scientist / Evaluator" "Submits LLM evaluation and red-team jobs through eval-hub"

        evalHubContrib = softwareSystem "eval-hub-contrib" "Evaluation-framework adapter container images run as one-shot Kubernetes Jobs" {
            inspect = container "inspect adapter" "Runs Inspect AI evaluations: Petri audits, Bloom suites, inspect-evals benchmarks. Image odh-eval-hub-inspectai-rhel9" "Python 3.12, AIPCC CPU base"
            lighteval = container "lighteval adapter" "Runs HuggingFace LightEval tasks through the LiteLLM endpoint backend. Image odh-eval-hub-lighteval-rhel9" "Python 3.12, AIPCC CPU base"
            promptfoo = container "promptfoo adapter" "Runs promptfoo eval and red-team scans. Image odh-eval-hub-promptfoo-rhel9" "Python 3.12 + Node.js 24, UBI-minimal-pqc"
            providerYaml = container "provider.yaml registry" "Declares provider id, runtime image, resources and benchmark catalog" "YAML"
        }

        evalHub = softwareSystem "eval-hub (TrustyAI EvalHub)" "Creates adapter Jobs, mounts JobSpec and model Secret, receives status and results" "Internal ODH"
        sidecar = softwareSystem "EvalHub sidecar" "Pod-local model proxy resolving ref tokens and injecting SA tokens; callback relay" "Internal ODH"
        trustyaiOperator = softwareSystem "TrustyAI operator" "Installs eval-hub and the shared job ServiceAccount" "Internal ODH"
        k8s = softwareSystem "Kubernetes API" "Job scheduling" "External"
        modelServing = softwareSystem "Model serving (vLLM / KServe)" "OpenAI-compatible target, judge, auditor and grader models" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Experiment tracking for metrics and artifacts" "Internal ODH"
        externalModels = softwareSystem "External model APIs" "OpenAI, Anthropic, Ollama" "External"
        huggingface = softwareSystem "HuggingFace Hub / GitHub" "Runtime benchmark dataset downloads" "External"
        oci = softwareSystem "OCI registry" "Result artifact storage" "External"
        aipcc = softwareSystem "AIPCC base images + RHAI PyPI index" "Build-time base image and curated wheels for inspect and lighteval" "Internal ODH"

        user -> evalHub "Submits evaluation jobs"
        trustyaiOperator -> evalHub "Installs"
        evalHub -> k8s "Creates adapter Jobs" "HTTPS/6443"
        evalHub -> evalHubContrib "Launches adapter images as Jobs; reads provider.yaml"
        evalHubContrib -> sidecar "Status callbacks and model requests" "HTTP/localhost 8081"
        sidecar -> evalHub "Relays status and results"
        sidecar -> modelServing "Forwards inference with resolved credentials" "HTTP(S) per JobSpec"
        evalHubContrib -> externalModels "Inference for external providers" "HTTPS"
        evalHubContrib -> huggingface "Downloads datasets unless offline data staged" "HTTPS/443"
        evalHubContrib -> mlflow "Saves metrics and artifacts" "HTTP(S)"
        evalHubContrib -> oci "Pushes result artifacts (ORAS)" "HTTPS/443"
        evalHubContrib -> aipcc "Built on" "Build time"

        evalHub -> inspect "Launches as Job"
        evalHub -> lighteval "Launches as Job"
        evalHub -> promptfoo "Launches as Job"
        evalHub -> providerYaml "Reads provider registration"
        inspect -> sidecar "Model requests + callbacks" "HTTP/localhost"
        lighteval -> sidecar "Model requests + callbacks" "HTTP/localhost"
        promptfoo -> sidecar "Callbacks" "HTTP/localhost"
        promptfoo -> modelServing "Target, generation_provider and judge calls" "HTTP(S)"
        inspect -> huggingface "Datasets, BFCL, CyberSecEval" "HTTPS/443"
        lighteval -> huggingface "Task datasets" "HTTPS/443"
        inspect -> mlflow "Results" "HTTP(S)"
        lighteval -> mlflow "Results" "HTTP(S)"
        promptfoo -> oci "eval.json only" "HTTPS/443"
    }

    views {
        systemContext evalHubContrib "SystemContext" {
            include *
            autoLayout
        }

        container evalHubContrib "Containers" {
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
            }
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
