# Architecture Diagrams for rhoai-mcp

Generated from: `architecture/rhoai-3.7/rhoai-mcp.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `rhoai-mcp-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./rhoai-mcp-component.mmd) - Middleware chain, plugin manager, domain/composite plugins, embedded Planner and the CRs it consumes
- [Data Flows](./rhoai-mcp-dataflow.mmd) - Sequence diagram of OIDC and SA-as-actor tool calls, Planner catalog sync and AutoML prediction
- [Dependencies](./rhoai-mcp-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./rhoai-mcp-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./rhoai-mcp-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./rhoai-mcp-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./rhoai-mcp-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./rhoai-mcp-rbac.mmd) - Base (SA-as-actor) and OIDC ClusterRole variants

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; it renders automatically.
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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/rhoai-mcp.md
```
