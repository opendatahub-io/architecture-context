# Architecture Diagrams for mcp-lifecycle-module-operator

Generated from: `architecture/rhoai-3.7/mcp-lifecycle-module-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `mcp-lifecycle-module-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The module operator has no MCP business logic. It deploys the vendored MCP Lifecycle Operator operand. The diagrams show both identities and label which one owns each resource. No Routes, Ingresses or Gateways are created; all traffic is cluster-internal.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./mcp-lifecycle-module-operator-component.mmd) - Module internals, CR/ConfigMap inputs and the operand resources it applies
- [Data Flows](./mcp-lifecycle-module-operator-dataflow.mmd) - Platform-driven deployment, MCPServer admission/conversion, metrics scraping
- [Dependencies](./mcp-lifecycle-module-operator-dependencies.mmd) - Go library, platform and cluster dependencies

### For Architects
- [C4 Context](./mcp-lifecycle-module-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./mcp-lifecycle-module-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./mcp-lifecycle-module-operator-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./mcp-lifecycle-module-operator-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./mcp-lifecycle-module-operator-rbac.mmd) - Module and operand RBAC; cluster-wide secrets read and RBAC write are highlighted

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ````mermaid` code blocks. They render automatically.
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
- Include in security documentation as-is

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/mcp-lifecycle-module-operator.md
```
