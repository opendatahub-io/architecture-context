# Architecture Diagrams for llm-d-planner

Generated from: `architecture/rhoai-3.7/llm-d-planner.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned).

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-planner-component.mmd) - Internal components
- [Data Flows](./llm-d-planner-dataflow.mmd) - Sequence diagram of request/response flows
- [Dependencies](./llm-d-planner-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-planner-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-planner-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-planner-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-planner-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-planner-rbac.mmd) - RBAC permissions and bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks - renders automatically!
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
- Perfect for security reviews (precise technical details)

## Updating Diagrams

```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-planner.md --output-dir=architecture/rhoai-3.7/diagrams
```
