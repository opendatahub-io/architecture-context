# Architecture Diagrams for kueue-operator

Generated from: `architecture/rhoai-3.7/kueue-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `kueue-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: kueue-operator (Red Hat build of Kueue Operator) contains no queueing logic. It renders a singleton `Kueue/cluster` CR into the upstream Kueue operand (`kueue-controller-manager`). The diagrams show both the operator and the operand it deploys. No Routes or Ingresses are created; all traffic is in-cluster. The visibility server (8082) and the v1alpha1 Cohort/Topology CRDs are embedded but not active, and are shown as dormant or skipped.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./kueue-operator-component.mmd) - Operator, reconciler, operand and the resources it applies
- [Data Flows](./kueue-operator-dataflow.mmd) - Sequence diagram of reconciliation, workload admission and metrics scraping
- [Dependencies](./kueue-operator-dependencies.mmd) - Runtime, build and integrated-framework dependency graph

### For Architects
- [C4 Context](./kueue-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./kueue-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./kueue-operator-security-network.mmd) - Visual network topology with NetworkPolicy boundaries
- [Security Network Diagram (ASCII)](./kueue-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, admission, secrets, FIPS and known risks
- [RBAC Visualization](./kueue-operator-rbac.mmd) - ServiceAccounts, bindings, roles and the resources they grant

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; they render automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/kueue-operator.md --output-dir=architecture/rhoai-3.7/diagrams
```
