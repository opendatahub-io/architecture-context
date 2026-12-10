# Architecture Diagrams for llm-d-batch-gateway

Generated from: `architecture/rhoai-3.7/llm-d-batch-gateway.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned).

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-batch-gateway-component.mmd) - API server, processor, GC, shared data plane
- [Data Flows](./llm-d-batch-gateway-dataflow.mmd) - Submission, sync/async execution, GC and orphan recovery
- [Dependencies](./llm-d-batch-gateway-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-batch-gateway-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-batch-gateway-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-batch-gateway-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-batch-gateway-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-batch-gateway-rbac.mmd) - GC pod-watcher Role and bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks
- **Live editor**: https://mermaid.live

**Manual PNG generation** (if needed):
```bash
npm install -g @mermaid-js/mermaid-cli
PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome mmdc -i diagram.mmd -o diagram.png -w 3000
```

### C4 Diagrams (.dsl files)
- **Structurizr Lite**: `docker run -p 8080:8080 -v .:/usr/local/structurizr structurizr/lite`
- **CLI export**: `structurizr-cli export -workspace diagram.dsl -format png`

### ASCII Diagrams (.txt files)
- View in any text editor; suitable for security reviews

## Updating Diagrams

```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-batch-gateway.md
```
