# Architecture Diagrams for llm-d-api-extensions

Generated from: `architecture/rhoai-3.7/llm-d-api-extensions.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-api-extensions-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: llm-d-api-extensions is a Python package of in-process vLLM endpoint plugins plus a worker extension. It has no pod, Service, Ingress, CRDs, RBAC or Secrets of its own. The diagrams show the plugins running inside the host vLLM server pod and serving `GET /plugins/llm-d-server-introspection/{config,devices,kv-cache}` on the vLLM API port (default 8000/TCP).

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-api-extensions-component.mmd) - Plugins, shared helpers, worker extension and the vLLM hooks they use
- [Data Flows](./llm-d-api-extensions-dataflow.mmd) - Sequence diagram of startup caching (incl. `collective_rpc`) and request-time queries with 200/503/500 outcomes
- [Dependencies](./llm-d-api-extensions-dependencies.mmd) - Python and platform dependency graph

### For Architects
- [C4 Context](./llm-d-api-extensions-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llm-d-api-extensions-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-api-extensions-security-network.mmd) - Visual network topology and disclosed data (editable)
- [Security Network Diagram (ASCII)](./llm-d-api-extensions-security-network.txt) - Precise text format for SAR submissions, including disclosed data, RBAC, secrets and risks
- [RBAC Visualization](./llm-d-api-extensions-rbac.mmd) - Access-control model (the package ships no RBAC; enforcement is inherited)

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
- Suitable for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-api-extensions.md
```
