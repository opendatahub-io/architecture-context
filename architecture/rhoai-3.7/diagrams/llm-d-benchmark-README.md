# Architecture Diagrams for llm-d-benchmark

Generated from: `architecture/rhoai-3.7/llm-d-benchmark.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). The shared `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-benchmark-component.mmd) - CLI, harness/data-access Pods, and the stack under test
- [Data Flows](./llm-d-benchmark-dataflow.mmd) - Sequence diagram of standup, benchmark run, and results store flows
- [Dependencies](./llm-d-benchmark-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-benchmark-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-benchmark-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-benchmark-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-benchmark-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-benchmark-rbac.mmd) - RBAC permissions and bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; renders automatically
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-benchmark.md
```
