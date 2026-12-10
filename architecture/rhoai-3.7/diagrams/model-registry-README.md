# Architecture Diagrams for model-registry

Generated from: `architecture/rhoai-3.7/model-registry.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `model-registry-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover what the `red-hat-data-services/model-registry` repository builds for RHOAI 3.7:

- The `odh-model-registry-rhel9` image, which runs both the registry server (`model-registry proxy`) and the catalog server (`model-registry catalog`).
- The `odh-model-registry-job-async-upload-rhel9` Job image.

Per-instance Deployments, Services, the kube-rbac-proxy and external exposure are created by model-registry-operator and rhods-operator. They appear only where they front or configure this component. The InferenceService controller and the `model-registry://` storage initializer are upstream-only (not built by Konflux for RHOAI), so they are drawn dashed or grey. The RBAC diagram shows the upstream controller roles, because the registry and catalog servers need no Kubernetes RBAC.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./model-registry-component.mmd) - Registry and catalog servers, catalog plugins, async-upload Job, datastores and the operators that deploy them
- [Data Flows](./model-registry-dataflow.mmd) - Sequence diagram of dashboard registry access, catalog ingestion and browsing, async model transfer and the optional InferenceService sync
- [Dependencies](./model-registry-dependencies.mmd) - Datastores, key libraries with versions, RHOAI components and external services

### For Architects
- [C4 Context](./model-registry-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./model-registry-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./model-registry-security-network.mmd) - Trust zones, ports, TLS and auth per hop. The servers with no in-process auth are highlighted (editable)
- [Security Network Diagram (ASCII)](./model-registry-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets, FIPS and known risks
- [RBAC Visualization](./model-registry-rbac.mmd) - ServiceAccount → bindings → roles → API resources for the upstream-only controller

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown inside ```` ```mermaid ```` code blocks. It renders automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/model-registry.md --output-dir=architecture/rhoai-3.7/diagrams
```
