# Architecture Diagrams for odh-dashboard

Generated from: `architecture/rhoai-3.7/odh-dashboard.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `odh-dashboard-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the RHOAI 3.7 dashboard: the Go `dashboard-operator` (and its optional validating webhook), the `rhods-dashboard` pod (kube-rbac-proxy, Node backend/SPA, core-bff), the 11 operator-deployed Module Federation BFFs, and the legacy-URL nginx redirect. The `ai-safety` image is built by Konflux but is not deployed by the operator on this branch. The platform Gateway, rhods-operator and feature backends are external to this repository.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./odh-dashboard-component.mmd) - Operator, dashboard pod, module BFFs, redirect and the resources the operator applies
- [Data Flows](./odh-dashboard-dataflow.mmd) - Sequence diagram of user request, module federation, operator reconcile and legacy redirect flows
- [Dependencies](./odh-dashboard-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./odh-dashboard-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./odh-dashboard-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./odh-dashboard-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./odh-dashboard-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./odh-dashboard-rbac.mmd) - RBAC permissions and bindings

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/odh-dashboard.md
```
