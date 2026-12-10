# Architecture Diagrams for model-registry-operator

Generated from: `architecture/rhoai-3.7/model-registry-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `model-registry-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: One image runs three operators (`aihub`, `modelregistry`, `catalog`). The diagrams show the AIHub meta-operator deploying the other two, plus the data planes they create: per-registry REST servers with PostgreSQL, and the singleton Model Catalog.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./model-registry-operator-component.mmd) - The three operators, CRs, webhooks and the resources they create
- [Data Flows](./model-registry-operator-dataflow.mmd) - Sequence diagram of AIHub activation, ModelRegistry provisioning and a registry API request
- [Dependencies](./model-registry-operator-dependencies.mmd) - Go libraries, platform dependencies and integration points

### For Architects
- [C4 Context](./model-registry-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./model-registry-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./model-registry-operator-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./model-registry-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, TLS, NetworkPolicy, secrets and risks
- [RBAC Visualization](./model-registry-operator-rbac.mmd) - Operator and operand ServiceAccounts, Groups, bindings and permissions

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/model-registry-operator.md --output-dir=architecture/rhoai-3.7/diagrams
```
