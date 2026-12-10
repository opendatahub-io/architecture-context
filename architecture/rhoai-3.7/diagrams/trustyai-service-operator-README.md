# Architecture Diagrams for trustyai-service-operator

Generated from: `architecture/rhoai-3.7/trustyai-service-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `trustyai-service-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover both operators built from this repository: `trustyai-operator-module`, which reconciles the cluster-scoped `TrustyAI` component CR, and the `trustyai-service-operator` manager. The manager hosts the TAS, LMES, EvalHub and NeMo Guardrails controllers, which are enabled in the RHOAI overlay. They also show the operands these controllers deploy. The Kueue JOB_MGR controller is only enabled in the `odh-kueue` overlay, so it is not shown.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./trustyai-service-operator-component.mmd) - Module operator, manager controllers, CRDs and the operands they create
- [Data Flows](./trustyai-service-operator-dataflow.mmd) - Sequence diagram of the TAS API, KServe payload logging, LMEvalJob, EvalHub and NeMo Guardrails flows
- [Dependencies](./trustyai-service-operator-dependencies.mmd) - Go library, platform and integration dependency graph

### For Architects
- [C4 Context](./trustyai-service-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./trustyai-service-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./trustyai-service-operator-security-network.mmd) - Visual network topology with trust zones. Unauthenticated or weaker-TLS elements are highlighted in red
- [Security Network Diagram (ASCII)](./trustyai-service-operator-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, unauthenticated endpoints and security observations
- [RBAC Visualization](./trustyai-service-operator-rbac.mmd) - Service accounts, bindings, ClusterRoles and API resources

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown inside a fenced `mermaid` code block. It renders automatically.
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
- Use for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/trustyai-service-operator.md
```
