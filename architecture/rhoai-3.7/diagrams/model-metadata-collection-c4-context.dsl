workspace {
    model {
        maintainer = person "Maintainer / CI" "Runs offline generators and commits catalog YAML"
        dataScientist = person "Data Scientist" "Browses models, MCP servers, agents and runtimes in the RHOAI catalog"

        mmc = softwareSystem "model-metadata-collection" "Curated YAML catalogs of Red Hat AI models, MCP servers, agents and serving runtimes, shipped as a static data image" {
            extractor = container "model-extractor" "Discovers HF collections, scans ModelCar images, enriches metadata, writes model/MCP/agent catalogs" "Go CLI (offline)"
            srCatalog = container "serving-runtime-catalog" "Generates the serving runtime catalog from controller source images, kustomize overlays and SBOMs" "Go CLI (offline)"
            srValidate = container "serving-runtime-validate" "Validates runtime catalog against pinned model-registry OpenAPI schemas" "Go CLI (offline)"
            report = container "metadata-report" "Reports metadata completeness and data-source quality" "Go CLI (offline)"
            dataRepo = container "data/*.yaml" "Committed catalogs: 123 validated + 60 other models, 12 MCP servers, 14 agents, 24 runtimes" "YAML"
            image = container "odh-model-metadata-collection-rhel10" "UBI 10 minimal data image, /app/data VOLUME, UID 1001, sleep infinity, no ports" "Container image"
        }

        huggingface = softwareSystem "HuggingFace Hub" "Model collections, metadata and READMEs" "External"
        rhRegistry = softwareSystem "registry.redhat.io" "ModelCar, MCP and controller source images; SBOM attestations" "External"
        github = softwareSystem "GitHub (agentic-starter-kits)" "Agent catalog source" "External"
        quay = softwareSystem "quay.io/rhoai" "Image registry for the shipped data image" "External"
        konflux = softwareSystem "Konflux" "RHOAI build pipeline (hermetic)" "External"

        modelRegistry = softwareSystem "model-registry (model catalog)" "Reads model, MCP and agent catalogs" "Internal ODH"
        mrOperator = softwareSystem "model-registry-operator" "Serving runtime loader reads runtime catalog" "Internal ODH"
        rhodsOperator = softwareSystem "rhods-operator" "Picks up new image digests via build nudge" "Internal ODH"
        kserve = softwareSystem "KServe (odh-kserve-llmisvc-controller)" "Source of runtime templates and kustomize overlays" "Internal ODH"
        dashboard = softwareSystem "odh-dashboard" "Lists templates labeled opendatahub.io/dashboard" "Internal ODH"

        maintainer -> extractor "Runs"
        maintainer -> srCatalog "Runs"
        extractor -> huggingface "Fetches collections and READMEs" "HTTPS/443, Bearer HF_TOKEN optional"
        extractor -> rhRegistry "Reads ModelCar manifests and layers" "HTTPS/443"
        extractor -> github "Fetches agent.yaml / README" "HTTPS/443, Bearer GITHUB_TOKEN optional"
        srCatalog -> rhRegistry "skopeo copy / cosign SBOM download" "HTTPS/443, --authfile"
        srCatalog -> kserve "Extracts templates from controller source images"
        extractor -> dataRepo "Writes catalogs"
        srCatalog -> dataRepo "Writes runtime catalog"
        srValidate -> dataRepo "Validates"
        report -> dataRepo "Reads"
        konflux -> dataRepo "Builds image from" "Dockerfile.konflux"
        konflux -> quay "Pushes image" "HTTPS/443"
        konflux -> rhodsOperator "Build nudge (image digest)"
        image -> quay "Published to"
        modelRegistry -> image "Reads /app/data catalogs" "volume / file"
        mrOperator -> image "Reads serving runtime catalog" "volume / file"
        dashboard -> modelRegistry "Displays catalog entries"
        dataScientist -> dashboard "Browses catalog"
    }

    views {
        systemContext mmc "SystemContext" {
            include *
            autoLayout
        }

        container mmc "Containers" {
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
        }
    }
}
