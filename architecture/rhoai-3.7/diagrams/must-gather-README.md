# Architecture Diagrams for must-gather

Generated from: `architecture/rhoai-3.7/must-gather.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned).

must-gather is an on-demand diagnostic container image. It has no listener, Service, Ingress, or CRDs, so the diagrams focus on its read-only egress to the Kubernetes API and on what ends up in the support bundle.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./must-gather-component.mmd) - Entrypoint, libraries, collectors and the CRs they read
- [Data Flows](./must-gather-dataflow.mmd) - Sequence diagram of the OpenShift and xKS gather flows
- [Dependencies](./must-gather-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./must-gather-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./must-gather-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./must-gather-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./must-gather-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets and key risks
- [RBAC Visualization](./must-gather-rbac.mmd) - RBAC for OCP (cluster-admin) and the xKS Job (`must-gather-reader`)

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks, which render automatically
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/must-gather.md
```
