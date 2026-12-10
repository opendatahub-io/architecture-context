# Architecture Diagrams for llm-d-routing-sidecar

Generated from: `architecture/rhoai-3.7/llm-d-routing-sidecar.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-routing-sidecar-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The upstream repository is deprecated. RHOAI 3.7 ships `odh-llm-d-routing-sidecar` built from `llm-d-router` (`cmd/pd-sidecar`). These diagrams describe the predecessor implementation, whose port contract (8000 → 8001), `/health` probe and `x-prefiller-host-port` header protocol carried over. The `deploy/` scaffold (Route, Service, exec RBAC) isn't a working deployment and is shown as such.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-routing-sidecar-component.mmd) - Proxy routes, P/D connectors, SSRF allowlist and decode-pod placement
- [Data Flows](./llm-d-routing-sidecar-dataflow.mmd) - Sequence diagram of the nixlv2 prefill/decode flow, passthrough and allowlist maintenance
- [Dependencies](./llm-d-routing-sidecar-dependencies.mmd) - Go library, runtime and platform dependency graph

### For Architects
- [C4 Context](./llm-d-routing-sidecar-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llm-d-routing-sidecar-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-routing-sidecar-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-routing-sidecar-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, crypto and risks
- [RBAC Visualization](./llm-d-routing-sidecar-rbac.mmd) - Scaffold Roles and bindings (exec role bound to `system:authenticated`; unwired SSRF role)

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks - renders automatically
- **Live editor**: https://mermaid.live (paste code, edit, export)
- **Editable**: Modify and regenerate if needed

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-routing-sidecar.md
```
