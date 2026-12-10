# Architecture Diagrams for ray-module-operator

Generated from: `architecture/rhoai-3.7/ray-module-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `ray-module-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: ray-module-operator is the Ray module in the RHOAI modular architecture. It reconciles the cluster-scoped `Ray/default-ray` CR and installs the KubeRay operator (1.7.1) as its operand in `applicationsNamespace`. The diagrams show both the module operator and the operand objects it deploys. KubeRay internals (RayCluster reconciliation, dashboard routing) are only outlined.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./ray-module-operator-component.mmd) - Controller internals, reconcile action pipeline and the operand objects it applies
- [Data Flows](./ray-module-operator-dataflow.mmd) - Sequence diagram of reconciliation, RayCluster admission, metrics scraping, TLS profile reload and removal
- [Dependencies](./ray-module-operator-dependencies.mmd) - Library and platform dependency graph

### For Architects
- [C4 Context](./ray-module-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./ray-module-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./ray-module-operator-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./ray-module-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, webhook, secrets and risk notes
- [RBAC Visualization](./ray-module-operator-rbac.mmd) - RBAC permissions and bindings. The broad manager-role is highlighted in red.

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks and it renders automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/ray-module-operator.md
```
