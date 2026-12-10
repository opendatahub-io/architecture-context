# Architecture Diagrams for mlflow-operator

Generated from: `architecture/rhoai-3.7/mlflow-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `mlflow-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the mlflow-operator controller manager (MLflow, MLflowOperator and Namespace RBAC reconcilers) and the operands it renders from its embedded Helm chart: the MLflow tracking server, the optional artifacts server, the migration Job and the maintenance CronJobs. The data-science-gateway, the platform Auth CR, external databases and object storage are outside this repository. They appear only where the operator or its operands interact with them.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./mlflow-operator-component.mmd) - Reconcilers, CRDs, the embedded Helm chart and the operands and platform objects they create
- [Data Flows](./mlflow-operator-dataflow.mmd) - Sequence diagram of gateway requests with SSAR, CR reconciliation with migration, workspace RBAC provisioning and metrics scraping
- [Dependencies](./mlflow-operator-dependencies.mmd) - Go libraries, platform integrations, consumers and external stores

### For Architects
- [C4 Context](./mlflow-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./mlflow-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./mlflow-operator-security-network.mmd) - Trust zones, ports, TLS and auth per hop (editable)
- [Security Network Diagram (ASCII)](./mlflow-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets, TLS and known risks
- [RBAC Visualization](./mlflow-operator-rbac.mmd) - ServiceAccounts and groups → bindings → roles → API resources

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; they render automatically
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/mlflow-operator.md --output-dir=architecture/rhoai-3.7/diagrams
```
