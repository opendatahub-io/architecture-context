# Architecture Diagrams for llm-d-prism

Generated from: `architecture/rhoai-3.7/llm-d-prism.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `llm-d-prism-README.md` because `README.md` in this directory indexes the platform diagrams.

**Context**: Prism is an auxiliary benchmark dashboard and Results Store. It runs as a single Node.js container on Google Cloud Run. It has no CRDs, no Kubernetes manifests or RBAC, and no runtime dependency on ODH/RHOAI platform components. The RBAC diagram therefore shows the application-level authorization model.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-prism-component.mmd) - Internal components
- [Data Flows](./llm-d-prism-dataflow.mmd) - Sequence diagram of request/response flows
- [Dependencies](./llm-d-prism-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-prism-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-prism-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-prism-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-prism-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-prism-rbac.mmd) - Application-level roles and permissions (no Kubernetes RBAC)

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks - renders automatically!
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
- Perfect for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-prism.md
```
