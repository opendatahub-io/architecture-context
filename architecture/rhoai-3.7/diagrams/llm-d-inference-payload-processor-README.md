# Architecture Diagrams for llm-d-inference-payload-processor

Generated from: `architecture/rhoai-3.7/llm-d-inference-payload-processor.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `llm-d-inference-payload-processor-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-inference-payload-processor-component.mmd) - ext-proc, health and metrics servers, plugin pipeline, ConfigMap reconciler and datalayer
- [Data Flows](./llm-d-inference-payload-processor-dataflow.mmd) - Payload-aware routing, adapter mapping discovery and observability flows
- [Dependencies](./llm-d-inference-payload-processor-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-inference-payload-processor-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-inference-payload-processor-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-inference-payload-processor-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-inference-payload-processor-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-inference-payload-processor-rbac.mmd) - RBAC permissions and bindings, including the missing TokenReview/SAR grants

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
- View in any text editor; suitable as-is for security reviews

## Updating Diagrams

```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-inference-payload-processor.md
```
