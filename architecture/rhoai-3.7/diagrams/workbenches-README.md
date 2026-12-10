# Architecture Diagrams for workbenches

Generated from: `architecture/rhoai-3.7/workbenches.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `workbenches-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the RHOAI 3.7 Workspaces controller (`workspaces-controller`, the only Konflux-built artifact in this repository) in gateway mode (`overlays/gateway`). They include the per-workspace resources the controller creates: StatefulSet, Services, kube-rbac-proxy sidecar, ClusterRoleBinding, HTTPRoute and ReferenceGrant. The upstream-only `workspaces-backend` and `workspaces-frontend` appear as dashed or "Upstream" elements, because they are not RHOAI 3.7 deliverables. Istio mode (VirtualService) is upstream Kubeflow only and is also shown dashed.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./workbenches-component.mmd) - Manager, reconcilers, webhooks, TLS watcher, CRs and the per-workspace resources they create
- [Data Flows](./workbenches-dataflow.mmd) - Sequence diagram of Workspace creation, IDE access through the gateway, activity probes and culling, and metrics scraping
- [Dependencies](./workbenches-dependencies.mmd) - Libraries, platform services and RHOAI integrations

### For Architects
- [C4 Context](./workbenches-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./workbenches-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./workbenches-security-network.mmd) - Trust zones, ports, TLS and auth per hop (editable)
- [Security Network Diagram (ASCII)](./workbenches-security-network.txt) - Precise text format for SAR submissions, with NetworkPolicies, RBAC, webhooks, secrets, FIPS and known risks
- [RBAC Visualization](./workbenches-rbac.mmd) - ServiceAccounts → bindings → roles → API resources; `bind` on all ClusterRoles and cluster-wide `pods/exec` are highlighted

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/workbenches.md --output-dir=architecture/rhoai-3.7/diagrams
```
