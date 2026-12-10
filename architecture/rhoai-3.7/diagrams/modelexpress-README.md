# Architecture Diagrams for modelexpress

Generated from: `architecture/rhoai-3.7/modelexpress.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `modelexpress-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: ModelExpress ships two images in RHOAI 3.7: the OpenShift build of the operator (`odh-modelexpress-operator-rhel9`) and the coordinator server it deploys per `ModelExpressServer` CR (`odh-modelexpress-rhel9`). Model weights move worker-to-worker over NIXL RDMA and never pass through the coordinator. The upstream Helm chart and CI-only artifacts are not shown.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./modelexpress-component.mmd) - Operator, generated per-CR resources and the server's gRPC services
- [Data Flows](./modelexpress-dataflow.mmd) - Sequence diagram of reconcile, P2P cold start, server-cache download and metrics scraping
- [Dependencies](./modelexpress-dependencies.mmd) - Library, platform and external-service dependency graph

### For Architects
- [C4 Context](./modelexpress-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./modelexpress-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./modelexpress-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./modelexpress-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets, crypto and observations
- [RBAC Visualization](./modelexpress-rbac.mmd) - Operator ClusterRoles and generated server Role / auth-delegator bindings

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/modelexpress.md
```
