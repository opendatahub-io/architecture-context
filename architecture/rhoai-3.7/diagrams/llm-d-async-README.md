# Architecture Diagrams for llm-d-async

Generated from: `architecture/rhoai-3.7/llm-d-async.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-async-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: llm-d-async is a stateless queue-consumer worker. It has no CRDs, no Kubernetes Service, no Ingress and no RBAC shipped by its Helm chart. All data-plane traffic is outbound from the pod: to the broker (Redis/Valkey, PostgreSQL or GCP Pub/Sub), to the llm-d inference gateway, and to Prometheus for dispatch gating. The RBAC diagram shows the permissions the chart does *not* grant but that some configurations need.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-async-component.mmd) - Transport flow, gates, merge policy, worker pools, transforms and library modules
- [Data Flows](./llm-d-async-dataflow.mmd) - Sequence diagram of redis-sortedset, sql, s3_multipart and observability flows
- [Dependencies](./llm-d-async-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-async-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-async-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-async-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-async-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-async-rbac.mmd) - ServiceAccount and the permissions it would need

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-async.md
```
