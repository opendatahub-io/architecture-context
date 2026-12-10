# Architecture Diagrams for notebooks

Generated from: `architecture/rhoai-3.7/notebooks.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `notebooks-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The notebooks repository ships container images (Jupyter, code-server and pipeline-runtime images, including the dual-mode universal image) and the `manifests/rhoai/base` ImageStream kustomize base. It has no controller, Service, Route, NetworkPolicy, RBAC or Secret of its own. The kube-rbac-proxy sidecar, per-workbench Service, HTTPRoute and NetworkPolicies come from the ODH Notebook Controller. The diagrams show them as the platform context the images are designed for. The che-code workbench is in development and is drawn dashed/grey.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./notebooks-component.mmd) - Image families, entrypoints, the code-server culler shim, build inputs and the ImageStream manifests
- [Data Flows](./notebooks-dataflow.mmd) - Sequence diagram of opening a workbench, code-server request and culling, Elyra pipeline execution and image delivery
- [Dependencies](./notebooks-dependencies.mmd) - Build-time and runtime dependencies with versions, plus platform integrations

### For Architects
- [C4 Context](./notebooks-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./notebooks-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./notebooks-security-network.mmd) - Trust zones; unauthenticated in-pod listeners highlighted in red
- [Security Network Diagram (ASCII)](./notebooks-security-network.txt) - Precise text format for SAR submissions, including secrets, FIPS and supply-chain notes
- [RBAC Visualization](./notebooks-rbac.mmd) - Platform-supplied authorization (kube-rbac-proxy SAR, controller-assigned SA). The repo defines no RBAC.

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
- Suited to security reviews, because the technical details are exact

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/notebooks.md --output-dir=architecture/rhoai-3.7/diagrams
```
