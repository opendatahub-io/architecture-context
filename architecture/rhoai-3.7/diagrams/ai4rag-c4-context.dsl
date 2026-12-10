workspace "ai4rag (RHOAI 3.7)" "RAG Templates Optimization Engine behind AutoRAG" {
    model {
        dataScientist = person "Data Scientist" "Runs AutoRAG to find the best RAG Pattern for their documents and benchmark"

        dsp = softwareSystem "Data Science Pipelines" "Kubeflow Pipelines runtime hosting the AutoRAG step pods; supplies env-var secrets and CA bundles" "Internal RHOAI"
        pipelinesComponents = softwareSystem "pipelines-components (AutoRAG)" "Pipeline components that import ai4rag; own notebook, leaderboard and starter-kit generation" "Internal RHOAI"

        ai4rag = softwareSystem "ai4rag" "Python library v0.28.0: optimizes RAG templates with MPS and HPO over a RAG search space; no network listeners" {
            experiment = container "AI4RAGExperiment" "Orchestrates MPS, HPO loop, indexing, inference, evaluation, result streaming" "Python module"
            hpo = container "HPO Optimizers" "GAM-based and random search over the search space" "Python (pygam)"
            ragPipeline = container "RAG Pipeline" "Chunking, embedding, retrieval, Agentic/Sequential RAG templates" "Python (Docling, LangChain)"
            vectorStores = container "Vector Store Adapters" "Milvus, Milvus Lite, pgvector, Neo4j with TLS handling" "Python (pymilvus, asyncpg, neo4j)"
            evaluators = container "Evaluators" "unitxt, RAGAS, LLM-as-a-Judge" "Python"
            clients = container "Clients and URL Trust Policy" "MaaS (openai) and S3 (boto3) factories; enforces TLS for non-local hosts" "Python"
            dataUtils = container "Data Utilities" "Document discovery, S3 download, Docling extraction subprocess pool (RapidOCR, Whisper)" "Python"
            eventHandlers = container "Event Handlers" "LocalEventHandler (filesystem) and KFPEventHandler (Kubeflow Pipelines)" "Python"
        }

        maas = softwareSystem "OpenShift AI Models-as-a-Service" "OpenAI-compatible endpoint for foundation, embedding and judge models" "Internal RHOAI"
        s3 = softwareSystem "S3-compatible Storage" "AWS S3 / ODF / MinIO holding input documents and benchmark data" "External"
        milvus = softwareSystem "Milvus / Zilliz Cloud" "Remote vector database (dense + BM25 hybrid search)" "External"
        postgres = softwareSystem "PostgreSQL + pgvector" "Vector + tsvector hybrid search" "External"
        neo4j = softwareSystem "Neo4j" "Knowledge-graph indexing and graph retrieval (APOC)" "External"
        hf = softwareSystem "Hugging Face Hub" "Revision-pinned RapidOCR and Whisper artifacts (connected mode only)" "External"

        dataScientist -> dsp "Starts AutoRAG pipeline run"
        dsp -> pipelinesComponents "Executes AutoRAG steps"
        pipelinesComponents -> ai4rag "Imports and runs AI4RAGExperiment" "In-process Python"
        pipelinesComponents -> experiment "Creates and runs" "In-process Python"

        experiment -> hpo "Requests candidate patterns"
        experiment -> ragPipeline "Chunks, embeds, retrieves, generates"
        experiment -> evaluators "Scores answers"
        experiment -> eventHandlers "Streams results"
        experiment -> dataUtils "Loads documents and benchmark"
        ragPipeline -> vectorStores "Indexes and retrieves"
        ragPipeline -> clients "Uses MaaS client"
        evaluators -> clients "Uses MaaS client for judge"
        dataUtils -> clients "Uses S3 client"

        clients -> maas "Model listing, chat/completions, embeddings" "HTTPS/443, Bearer API key"
        clients -> s3 "Downloads documents" "HTTPS/443, AWS SigV4"
        vectorStores -> milvus "Vector indexing and hybrid search" "gRPC/19530, TLS, token"
        vectorStores -> postgres "Vector + full-text search" "PostgreSQL/5432, TLS verify-full (non-local)"
        vectorStores -> neo4j "Graph indexing and retrieval" "Bolt/7687, TLS, password"
        dataUtils -> hf "Downloads OCR/ASR models" "HTTPS/443, no auth"

        ai4rag -> maas "Model listing, chat/completions, embeddings, judging" "HTTPS/443, Bearer API key"
        ai4rag -> s3 "Downloads documents" "HTTPS/443, AWS SigV4"
        ai4rag -> milvus "Vector indexing and hybrid search" "gRPC/19530"
        ai4rag -> postgres "Vector + full-text search" "PostgreSQL/5432"
        ai4rag -> neo4j "Knowledge-graph indexing and retrieval" "Bolt/7687"
        ai4rag -> hf "Downloads pinned OCR/ASR models (connected)" "HTTPS/443"
    }

    views {
        systemContext ai4rag "SystemContext" {
            include *
            autoLayout
        }

        container ai4rag "Containers" {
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
                background #6aa9ef
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Internal RHOAI" {
                background #7ed321
                color #000000
            }
        }
    }
}
