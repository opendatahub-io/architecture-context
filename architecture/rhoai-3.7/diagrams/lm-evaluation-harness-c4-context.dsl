workspace "lm-evaluation-harness (RHOAI 3.7)" {
    model {
        user = person "Data Scientist" "Runs LLM benchmark evaluations via LMEvalJob or EvalHub"

        lmes = softwareSystem "lm-evaluation-harness" "odh-ta-lmes-job-rhel9: batch Job image running EleutherAI lm-eval benchmarks (no listeners)" {
            adapter = container "main.py EvalHub adapter" "Loads /meta/job.json, runs simple_evaluate via local-completions, reports via SDK callbacks" "Python (eval-hub-sdk FrameworkAdapter)"
            cli = container "lm_eval CLI" "CLI entry used by TrustyAI LMEvalJob driver path" "Python console script"
            engine = container "lm_eval package" "Task registry, model backends, metrics, caching" "Python library"
            ociScript = container "scripts/oci.py" "Packages output/ as OCI artifact and pushes with skopeo" "Python + skopeo"
            s3Script = container "scripts/s3_downloader.py" "Stages models/datasets from S3 into hf_home" "Python + boto3"

            adapter -> engine "simple_evaluate() with local-completions"
            cli -> engine "cli_evaluate"
        }

        trustyai = softwareSystem "trustyai-service-operator" "Reconciles LMEvalJob CRs; ships EvalHub provider ConfigMap" "Internal ODH"
        evalhub = softwareSystem "eval-hub" "Creates evaluation Jobs, receives status/results callbacks" "Internal ODH"
        sidecar = softwareSystem "eval-runtime-sidecar" "In-pod proxy injecting credentials for callbacks, MLflow, OCI" "Internal ODH"
        mlflow = softwareSystem "MLflow" "Evaluation result persistence" "Internal ODH"
        inference = softwareSystem "KServe / vLLM / llm-d" "OpenAI-compatible model endpoint under evaluation" "Internal ODH"
        aipcc = softwareSystem "AIPCC base images" "CUDA 13.0 / CPU torch 2.13 RHEL 9.8 runtimes" "External"
        hf = softwareSystem "Hugging Face Hub" "Datasets, tokenizers, metrics" "External"
        oci = softwareSystem "OCI Registry" "Results artifact storage" "External"
        s3 = softwareSystem "S3-compatible storage" "Model and dataset assets" "External"
        thirdParty = softwareSystem "Third-party model APIs" "OpenAI, Anthropic, watsonx.ai, TextSynth" "External"

        user -> trustyai "Creates LMEvalJob CR"
        user -> evalhub "Submits evaluation job"
        trustyai -> lmes "Launches as lmes-pod-image Job pod (with ta-lmes-driver)"
        evalhub -> lmes "Launches Job, mounts /meta/job.json and /test_data"
        lmes -> aipcc "Built FROM"

        adapter -> inference "POST /v1/completions" "HTTP/HTTPS, Bearer OPENAI_API_KEY"
        cli -> inference "Benchmark requests" "HTTP/HTTPS, Bearer token"
        adapter -> sidecar "Status, results, MLflow, OCI callbacks" "HTTP localhost:8080"
        sidecar -> evalhub "POST /api/v1/evaluations/jobs/{id}/events" "HTTPS/8443 TLS, SA token"
        sidecar -> mlflow "Save results" "HTTPS"
        engine -> hf "Download datasets/tokenizers (skipped offline)" "HTTPS/443, HF_TOKEN"
        adapter -> oci "Push results artifact (optional)" "HTTPS/443"
        ociScript -> oci "skopeo push output/" "HTTPS/443"
        s3Script -> s3 "Download assets" "HTTPS/443, AWS keys"
        cli -> thirdParty "Optional upstream backends" "HTTPS/443, provider API keys"
    }

    views {
        systemContext lmes "SystemContext" {
            include *
            autoLayout
        }

        container lmes "Containers" {
            include *
            autoLayout
        }

        styles {
            element "Software System" {
                background #4a90e2
                color #ffffff
            }
            element "Container" {
                background #6fa8dc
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
            element "Internal ODH" {
                background #7ed321
            }
        }
    }
}
