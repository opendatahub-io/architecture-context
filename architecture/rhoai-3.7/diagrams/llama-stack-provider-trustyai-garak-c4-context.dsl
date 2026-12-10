workspace {
    model {
        user = person "Data Scientist / AI Engineer" "Requests Garak red-teaming evaluations through eval-hub"

        garak = softwareSystem "TrustyAI Garak Adapter" "Garak LLM red-teaming FrameworkAdapter for RHOAI eval-hub (llama-stack-provider-trustyai-garak 0.5.1)" {
            adapter = container "GarakAdapter" "Validates JobSpec, resolves benchmark profile and mode, runs scans, parses results, reports via callbacks" "Python, eval-hub SDK"
            kfpAdapter = container "GarakKFPAdapter" "Adapter variant that forces KFP execution mode" "Python"
            core = container "Core library" "Profile/override merge, generator options, garak runner, pipeline steps, API key resolution and redaction" "Python"
            sdg = container "SDG / Intents" "Policy taxonomy loading and adversarial prompt generation" "Python, sdg-hub, LiteLLM"
            results = container "Result utilities" "JSONL/AVID parsing, TBSA, HTML ART report, sample export" "Python, Jinja2"
            pipeline = container "evalhub_garak_pipeline" "Six-step KFP v2 pipeline: validate, resolve_taxonomy, sdg_generate, prepare_prompts, garak_scan, write_kfp_outputs" "Kubeflow Pipelines v2 DSL"
            garakCli = container "garak CLI" "Runs probes and detectors against model endpoints" "garak 0.17.0+rhaiv.4 subprocess"
        }

        evalHub = softwareSystem "eval-hub" "Evaluation service; launches adapter Job, provides sidecar proxy and callbacks" "Internal RHOAI"
        dsp = softwareSystem "Data Science Pipelines" "Kubeflow Pipelines runtime for KFP-mode scans" "Internal RHOAI"
        operator = softwareSystem "trustyai-service-operator / opendatahub-operator" "Publishes garak-provider-image in trustyai-service-operator-config" "Internal RHOAI"
        k8s = softwareSystem "Kubernetes API" "Secret and ConfigMap reads" "External"
        models = softwareSystem "OpenAI-compatible model endpoints" "Target, judge, attacker, evaluator and SDG models (KServe/vLLM or external)" "External"
        s3 = softwareSystem "S3-compatible storage" "Data Connection bucket for KFP artifact exchange" "External"
        mlflow = softwareSystem "MLflow" "Optional result and artifact tracking" "Internal RHOAI"
        oci = softwareSystem "OCI registry" "Optional scan artifact persistence" "External"
        hf = softwareSystem "Hugging Face Hub / NLTK" "Model and corpus downloads used by garak" "External"

        user -> evalHub "Submits evaluation job"
        evalHub -> adapter "Creates Job, mounts JobSpec and model-auth secret"
        adapter -> evalHub "Status and result callbacks via sidecar" "HTTP/8080 localhost"
        kfpAdapter -> adapter "Extends"
        adapter -> core "Uses"
        adapter -> sdg "Uses for intents benchmark"
        adapter -> results "Parses reports"
        core -> garakCli "Launches with config.json" "subprocess, shell=False"
        adapter -> pipeline "Compiles and submits"
        pipeline -> dsp "Submit and poll runs" "HTTP(S) REST, Bearer SA token"
        pipeline -> operator "Resolves component image from ConfigMap" "HTTPS/443 via Kubernetes API"
        adapter -> k8s "Reads Data Connection Secret and image ConfigMap" "HTTPS/443, SA token"
        garakCli -> models "Red-team probes and judging" "HTTP(S) OpenAI API, Bearer API key"
        sdg -> models "Adversarial prompt generation" "HTTP(S) OpenAI API, Bearer API key"
        dsp -> models "KFP pods run SDG and scans" "HTTP(S), Bearer key from /mnt/model-auth"
        dsp -> s3 "KFP pods exchange artifacts" "HTTPS/443, SigV4"
        adapter -> s3 "Downloads results" "HTTPS/443, SigV4"
        adapter -> mlflow "Persists results (optional)" "HTTPS"
        adapter -> oci "Persists artifacts (optional)" "HTTPS"
        garakCli -> hf "Downloads models and corpora" "HTTPS/443"
    }

    views {
        systemContext garak "SystemContext" {
            include *
            autoLayout
        }

        container garak "Containers" {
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
        }
    }
}
