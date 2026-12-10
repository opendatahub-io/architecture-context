# Architecture Diagrams for openshell

Generated from: `architecture/rhoai-3.7/openshell.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `openshell-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: OpenShell ships four images in RHOAI 3.7: gateway, supervisor, sandbox and cli. It is installed with the Helm chart and `deploy/rhoai/install.py`. There is no operator and it defines no CRDs. Instead it consumes `agents.x-k8s.io` `Sandbox` from the Agent Sandbox Operator. The diagrams show the RHOAI defaults: PostgreSQL, OIDC, a passthrough Route, mTLS off and `workspaceMode: shared`. The OpenShell Dashboard has its own diagrams (`openshell-dashboard-*`).

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./openshell-component.mmd) - Gateway, supervisor, sandbox runtime, drivers and CLI
- [Data Flows](./openshell-dataflow.mmd) - Sequence diagram of sandbox creation, bootstrap, credential-injected egress and Dashboard access
- [Dependencies](./openshell-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./openshell-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./openshell-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./openshell-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./openshell-security-network.txt) - Precise text format for SAR submissions, including RBAC, NetworkPolicy, Secrets and crypto/FIPS notes
- [RBAC Visualization](./openshell-rbac.mmd) - ClusterRole (mode-dependent) and namespace Roles

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks and they render automatically.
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
- Suited to security reviews because the technical details are exact

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/openshell.md --output-dir=architecture/rhoai-3.7/diagrams
```
