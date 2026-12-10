# Architecture Diagrams for mcp-lifecycle-operator

Generated from: `architecture/rhoai-3.7/mcp-lifecycle-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `mcp-lifecycle-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./mcp-lifecycle-operator-component.mmd) - Controllers, webhook, gateway providers and the resources they manage
- [Data Flows](./mcp-lifecycle-operator-dataflow.mmd) - Sequence diagram of provisioning/verification, gateway exposure and metrics scrape
- [Dependencies](./mcp-lifecycle-operator-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./mcp-lifecycle-operator-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./mcp-lifecycle-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./mcp-lifecycle-operator-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./mcp-lifecycle-operator-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./mcp-lifecycle-operator-rbac.mmd) - RBAC permissions and bindings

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/mcp-lifecycle-operator.md
```
