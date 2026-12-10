# Architecture Diagrams for trustyai-service

Generated from: `architecture/rhoai-3.7/trustyai-service.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `trustyai-service-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: This is the Python (FastAPI on Hypercorn) reimplementation of the TrustyAI Service. The repo ships no Kubernetes manifests, CRDs or RBAC. trustyai-service-operator generates the Deployment, kube-rbac-proxy sidecar, Services, Routes and RBAC. The diagrams show the three container listeners: 8081 loopback behind kube-rbac-proxy, 4443 direct HTTPS with no auth, and 8080 health/ingestion with no auth. Elements owned by the operator are labelled as external.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./trustyai-service-component.mmd) - API and health apps, scheduler, storage layer, startup migration and `trustyai-migrate`
- [Data Flows](./trustyai-service-dataflow.mmd) - Sequence diagram of startup migration, KServe/ModelMesh ingestion, Dashboard API calls and Prometheus metrics
- [Dependencies](./trustyai-service-dependencies.mmd) - Python library, storage and platform dependency graph

### For Architects
- [C4 Context](./trustyai-service-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./trustyai-service-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./trustyai-service-security-network.mmd) - Listener topology with trust zones; unauthenticated surfaces highlighted
- [Security Network Diagram (ASCII)](./trustyai-service-security-network.txt) - Precise text format for SAR submissions, with secrets, startup ordering, crypto and security observations
- [RBAC Visualization](./trustyai-service-rbac.mmd) - No in-repo RBAC; kube-rbac-proxy grants that the operator provides, plus per-port authorization

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks to render them.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/trustyai-service.md --output-dir=architecture/rhoai-3.7/diagrams
```
