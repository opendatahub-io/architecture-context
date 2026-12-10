# Architecture Diagrams for odh-observability

Generated from: `architecture/rhoai-3.7/odh-observability.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `odh-observability-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./odh-observability-component.mmd) - Operator internals, proxies, operand CRs
- [Data Flows](./odh-observability-dataflow.mmd) - Reconciliation, metrics query, telemetry ingestion, label injection
- [Dependencies](./odh-observability-dependencies.mmd) - Prerequisite operators, libraries, consumers

### For Architects
- [C4 Context](./odh-observability-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./odh-observability-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./odh-observability-security-network.mmd) - Trust zones, ports, TLS, auth
- [Security Network Diagram (ASCII)](./odh-observability-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./odh-observability-rbac.mmd) - ServiceAccounts, roles, bindings (TargetAllocator Secret access highlighted in red)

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
- View in any text editor; suitable for security reviews as-is

## Updating Diagrams

```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/odh-observability.md --output-dir=architecture/rhoai-3.7/diagrams
```
