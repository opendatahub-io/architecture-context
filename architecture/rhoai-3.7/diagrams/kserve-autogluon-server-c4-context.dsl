workspace "kserve-autogluon-server" "C4 context for the RHOAI 3.7 AutoGluon model-serving runtime image" {
    model {
        dataScientist = person "Data Scientist" "Deploys AutoGluon models as InferenceServices (modelFormat: autogluon)"
        appClient = person "Inference Client" "Calls the model over KServe v1/v2 REST or v2 gRPC"

        autogluon = softwareSystem "KServe AutoGluon Server" "KServe runtime image serving AutoGluon TabularPredictor and TimeSeriesPredictor models (odh-kserve-autogluon-server-rhel9)" {
            entry = container "autogluonserver" "Entrypoint (python -m autogluonserver): parses args, prepares writable runtime paths, loads model, starts ModelServer" "Python 3.12"
            detected = container "AutoGluonDetectedModel" "Downloads model_dir, detects time-series vs tabular by trial load, applies version_compat, delegates" "kserve.Model"
            tabular = container "AutoGluonTabularModel" "v1/v2 REST and v2 gRPC; predict() or predict_proba()" "kserve.Model"
            timeseries = container "AutoGluonTimeSeriesModel" "v1 JSON forecast; returns mean and quantiles" "kserve.Model"
            repository = container "AutoGluonModelRepository" "Fallback multi-model load from model_dir subdirectories" "kserve.ModelRepository"
            modelServer = container "kserve.ModelServer" "FastAPI/uvicorn REST on 8080/TCP, gRPC on 8081/TCP, /metrics; no TLS, no auth" "Python (bundled kserve SDK)"
            storageLib = container "kserve-storage" "Downloads artifacts from S3, GCS, Azure, HDFS, HTTP(S), Git, HF, PVC" "Python (bundled)"
            autogluonLib = container "AutoGluon 1.5.0+rhaiv.3" "TabularPredictor / TimeSeriesPredictor (torch, LightGBM, XGBoost, fastai, Chronos); pickled artifacts" "Python library" "Library"
        }

        kserveController = softwareSystem "KServe Controller" "Selects ClusterServingRuntime kserve-autogluonserver and creates predictor pods, Service, storage-initializer" "Internal RHOAI"
        storageInit = softwareSystem "KServe storage-initializer" "Init container that pre-downloads storageUri into /mnt/models" "Internal RHOAI"
        odhModelController = softwareSystem "odh-model-controller / ODH Dashboard" "ServingRuntime template, Route/Gateway exposure and auth" "Internal RHOAI"
        ingress = softwareSystem "Platform Ingress" "Route / Gateway HTTPRoute, TLS termination and token auth" "Internal RHOAI"
        prometheus = softwareSystem "Prometheus" "User-workload monitoring" "External"
        objectStore = softwareSystem "Object Storage" "S3 / GCS / Azure / HDFS / HTTP(S) / Git / HF Hub" "External"
        aipccBase = softwareSystem "AIPCC Base Image" "rhai/base-image-cpu-rhel9 (Python, uv, OpenSSL)" "Internal RHOAI"
        rhaiIndex = softwareSystem "Red Hat AI Python Index" "Build-time source for +rhaiv AutoGluon wheels (3.5-EA2 cpu-ubi9 channel)" "External"

        dataScientist -> kserveController "Creates InferenceService via Kubernetes API"
        kserveController -> autogluon "Deploys predictor pod running this image"
        odhModelController -> ingress "Configures exposure and auth"
        appClient -> ingress "Inference requests" "HTTPS/443"
        ingress -> modelServer "Forwards requests via isvc-predictor Service" "HTTP/8080"
        storageInit -> objectStore "Downloads model" "HTTPS/443"
        storageInit -> detected "Populates /mnt/models" "Shared volume"
        prometheus -> modelServer "Scrapes /metrics" "HTTP/8080"

        entry -> modelServer "Starts"
        entry -> detected "Loads model"
        entry -> repository "Falls back on ModelMissingError"
        modelServer -> detected "Routes inference and metadata calls"
        detected -> storageLib "Storage.download(model_dir)"
        detected -> tabular "Delegates (tabular artifact)"
        detected -> timeseries "Delegates (time-series artifact)"
        tabular -> autogluonLib "predict / predict_proba"
        timeseries -> autogluonLib "predict"
        storageLib -> objectStore "Downloads remote model_dir" "HTTPS/443"

        autogluon -> aipccBase "Built on" "Container base"
        autogluon -> rhaiIndex "Build-time dependencies (hermetic prefetch)" "HTTPS"
    }

    views {
        systemContext autogluon "SystemContext" {
            include *
            autoLayout
        }

        container autogluon "Containers" {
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
            element "Library" {
                background #e8e8e8
                color #000000
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
        }
    }
}
