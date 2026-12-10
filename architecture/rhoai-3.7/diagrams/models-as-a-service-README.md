# Architecture Diagrams for models-as-a-service

Generated from: `architecture/rhoai-3.7/models-as-a-service.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `models-as-a-service-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover Models-as-a-Service (MaaS) at commit `b023251` (release `v0.1.1`): `maas-controller` with its reconcilers and validating webhooks, and the operands the controller deploys: per-tenant `maas-api`, the key-cleanup CronJob, the optional `maas-discovery` and the usage-logs tenancy proxy. The Gateway, Kuadrant (Authorino and Limitador), payload-processing (IPP), KServe and PostgreSQL are external to this repository. They appear only where MaaS configures them or depends on them.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./models-as-a-service-component.mmd) - Controller reconcilers, CRDs, deployed operands and generated resources
- [Data Flows](./models-as-a-service-dataflow.mmd) - Sequence diagram of API key minting, inference, model listing, reconciliation and key cleanup
- [Dependencies](./models-as-a-service-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./models-as-a-service-c4-context.dsl) - System context and container views in C4 format (Structurizr)
- [Component Overview](./models-as-a-service-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./models-as-a-service-security-network.mmd) - Trust zones, ports, TLS and auth on each hop
- [Security Network Diagram (ASCII)](./models-as-a-service-security-network.txt) - Precise text format for SAR submissions, with RBAC, gateway policy, secrets and key risks
- [RBAC Visualization](./models-as-a-service-rbac.mmd) - Service accounts, bindings, roles and resources (highlights controller RBAC creation and payload-processing's cluster-wide Secret read)

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks. They render automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/models-as-a-service.md --output-dir=architecture/rhoai-3.7/diagrams
```
