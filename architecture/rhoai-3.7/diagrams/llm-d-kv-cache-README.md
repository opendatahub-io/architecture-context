# Architecture Diagrams for llm-d-kv-cache

Generated from: `architecture/rhoai-3.7/llm-d-kv-cache.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-kv-cache-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: llm-d-kv-cache is mostly a Go library (the KV-Cache Indexer, which has since moved to llm-d-router). Its shipped image is the reference `kv-cache-manager` binary built from `examples/kv_events/online`. The repo defines no CRDs. Its `deploy/` kustomization references RBAC, Service and Route files that are missing, so network topology comes from the `vllm-setup-helm` reference chart. Example-only binaries (`pod_reconciler`, `kv_cache_index_service`) are drawn with dashed outlines.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-kv-cache-component.mmd) - Indexer libraries, kv-cache-manager pod, UDS tokenizer, PVC evictor, fs backend
- [Data Flows](./llm-d-kv-cache-dataflow.mmd) - Sequence diagram of KV event ingestion, pod scoring and PVC eviction
- [Dependencies](./llm-d-kv-cache-dependencies.mmd) - Go library, external service and platform dependency graph

### For Architects
- [C4 Context](./llm-d-kv-cache-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llm-d-kv-cache-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-kv-cache-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-kv-cache-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, crypto and multi-tenancy risks
- [RBAC Visualization](./llm-d-kv-cache-rbac.mmd) - Referenced but missing RBAC, and permissions the example would need

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks
- **Live editor**: https://mermaid.live (paste code, edit, export)

**Manual PNG generation** (if needed):
```bash
npm install -g @mermaid-js/mermaid-cli
PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome mmdc -i diagram.mmd -o diagram.png -w 3000
```

### C4 Diagrams (.dsl files)
- **Structurizr Lite**: `docker run -p 8080:8080 -v .:/usr/local/structurizr structurizr/lite`
- **CLI export**: `structurizr-cli export -workspace diagram.dsl -format png`

### ASCII Diagrams (.txt files)
- View in any text editor
- Include in documentation as-is
- Suited to security reviews because the technical details are exact

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-kv-cache.md
```
