# Architecture Diagrams for workbenches-operator

Generated from: `architecture/rhoai-3.7/workbenches-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `workbenches-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: workbenches-operator is a RHOAI module operator. It reconciles the cluster-scoped `Workbenches` CR (`default-workbenches`) to deploy the notebook stack and serves two mutating admission webhooks for `Notebook`. User-facing notebook ingress is created by the operands (odh-notebook-controller, workspaces-controller), not by this operator. The inactive `/convert` conversion webhook is excluded from the network diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./workbenches-operator-component.mmd) - Manager internals, CRs, webhooks and operands
- [Data Flows](./workbenches-operator-dataflow.mmd) - Sequence diagram of reconcile, Notebook admission and webhook TLS bootstrap
- [Dependencies](./workbenches-operator-dependencies.mmd) - Library, platform and operand dependency graph

### For Architects
- [C4 Context](./workbenches-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./workbenches-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./workbenches-operator-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./workbenches-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, NetworkPolicy, TLS and secrets
- [RBAC Visualization](./workbenches-operator-rbac.mmd) - RBAC permissions and bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ````mermaid` code blocks - renders automatically!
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/workbenches-operator.md
```
