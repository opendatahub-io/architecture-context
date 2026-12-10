# Architecture Diagrams for training-operator

Generated from: `architecture/rhoai-3.7/training-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `training-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: training-operator is the RHOAI downstream of Kubeflow Training Operator v1 (KFTO). One `/manager` binary reconciles the PyTorchJob, TFJob, XGBoostJob, PaddleJob, JAXJob and MPIJob CRDs, and serves a validating webhook (9443), metrics (8080, plain HTTP) and health probes (8081). It has no external exposure. The diagrams cover the operator in the `opendatahub` namespace and the resources it creates in user namespaces.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./training-operator-component.mmd) - Manager, per-framework reconcilers, webhook, cert rotator, and the resources each job creates
- [Data Flows](./training-operator-dataflow.mmd) - Sequence diagram of job admission, reconciliation, training runtime and metrics scraping
- [Dependencies](./training-operator-dependencies.mmd) - Go libraries, runtime services and platform integrations

### For Architects
- [C4 Context](./training-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./training-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./training-operator-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./training-operator-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, crypto and key risks
- [RBAC Visualization](./training-operator-rbac.mmd) - Operator ClusterRole, webhook Role, runtime MPI launcher Role and aggregated user roles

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/training-operator.md
```
