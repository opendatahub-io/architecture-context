# Architecture Diagrams for trainer-operator

Generated from: `architecture/rhoai-3.7/trainer-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `trainer-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: trainer-operator is the Trainer v2 module operator (commit `eb0737f`, operand Kubeflow Trainer 2.3.0). It deploys the Kubeflow Trainer control plane, 16 ClusterTrainingRuntimes and 3 ImageStreams from manifests embedded in its image. The operand (`kubeflow-trainer-controller-manager`) appears in these diagrams as a resource the operator deploys and manages. The operand's internal TrainJob handling is upstream behaviour and is not covered in detail. The component has no Routes, Ingress or service mesh.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./trainer-operator-component.mmd) - Operator internals, embedded templates and the rendered resources
- [Data Flows](./trainer-operator-dataflow.mmd) - Sequence diagram of reconciliation, removal, metrics scraping and TLS profile propagation
- [Dependencies](./trainer-operator-dependencies.mmd) - Platform, cluster and Go library dependency graph

### For Architects
- [C4 Context](./trainer-operator-c4-context.dsl) - System context, containers and manager components in C4 format (Structurizr)
- [Component Overview](./trainer-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./trainer-operator-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./trainer-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets, FIPS and observations
- [RBAC Visualization](./trainer-operator-rbac.mmd) - Operator and operand ClusterRoles and bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks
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
- Suitable for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/trainer-operator.md
```
