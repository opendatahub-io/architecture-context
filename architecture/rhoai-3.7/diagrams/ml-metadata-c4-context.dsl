workspace {
    model {
        dataScientist = person "Data Scientist" "Runs pipelines and views lineage in the dashboard"

        mlmd = softwareSystem "ML Metadata (odh-mlmd-grpc-server)" "Stateless gRPC server recording and querying ML lineage metadata in a relational DB" {
            server = container "metadata_store_server" "Serves ml_metadata.MetadataStoreService (~55 RPCs) on 0.0.0.0:8080; plaintext by default, optional TLS/mTLS via ssl_config" "C++ gRPC (static BoringSSL)"
            store = container "MetadataStore / RDBMS access objects" "Maps protobuf data model to SQL; schema init and migration at startup" "C++ library"
            sources = container "Metadata sources" "SQLite, MySQL (MariaDB Connector/C), PostgreSQL (libpq without SSL) drivers" "C++ library"
            pyclient = container "ml_metadata Python package" "Client SDK (pybind11 + gRPC); not shipped by RHOAI Konflux" "Python"

            server -> store "Per-request connections"
            store -> sources "Executes queries through"
        }

        dspo = softwareSystem "Data Science Pipelines Operator" "Deploys ds-pipeline-metadata-grpc-<dspa> and Envoy per DSPA; supplies DB config" "Internal RHOAI"
        kfp = softwareSystem "Data Science Pipelines (KFP v2)" "Driver, launcher and API server record and resolve lineage" "Internal RHOAI"
        envoy = softwareSystem "MLMD Envoy proxy" "gRPC-Web proxy for the dashboard (DSPO-deployed)" "Internal RHOAI"
        rhods = softwareSystem "rhods-operator" "Enables DSP component, which deploys DSPO" "Internal RHOAI"
        mariadb = softwareSystem "MariaDB / MySQL" "Per-DSPA persistent metadata database" "External"
        postgres = softwareSystem "PostgreSQL" "Optional alternate backend (no TLS possible)" "External"

        dataScientist -> envoy "Views lineage" "gRPC-Web/HTTPS"
        envoy -> server "Forwards queries" "gRPC/8080"
        kfp -> server "Records executions, artifacts, contexts" "gRPC/8080"
        rhods -> dspo "Enables"
        dspo -> mlmd "Deploys and configures"
        sources -> mariadb "Persists metadata" "MySQL/3306, optional TLS"
        sources -> postgres "Persists metadata (optional)" "PostgreSQL/5432, plaintext"
    }

    views {
        systemContext mlmd "SystemContext" {
            include *
            autoLayout
        }

        container mlmd "Containers" {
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
