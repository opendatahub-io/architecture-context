# Architecture Diagrams for kserve

Generated from: `architecture/rhoai-3.7/kserve.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `kserve-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the RHOAI 3.7 KServe control plane: `kserve-module`, `kserve-controller-manager`, `llmisvc-controller-manager`, the local model and kernel cache controllers and agents. They also cover the data-plane pieces built from this repository: the InferenceGraph router, the agent sidecar, storage-initializer and autogluon-server. The platform Gateway, odh-model-controller, llm-d images and vLLM/RHAIIS runtimes are external to this repository. They appear only where KServe creates or configures resources for them. The AutoGluon runtime has its own diagram set (`kserve-autogluon-server-*`).

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./kserve-component.mmd) - Controllers, webhooks, module operator, CRDs and the workloads they create
- [Data Flows](./kserve-dataflow.mmd) - Sequence diagram of module install, ISVC deployment and model loading, the LLMISVC (llm-d) request path and InferenceGraph requests
- [Dependencies](./kserve-dependencies.mmd) - Required and optional dependencies, with versions

### For Architects
- [C4 Context](./kserve-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./kserve-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./kserve-security-network.mmd) - Trust zones, ports, TLS and auth per hop (editable)
- [Security Network Diagram (ASCII)](./kserve-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets, TLS and known risks
- [RBAC Visualization](./kserve-rbac.mmd) - ServiceAccounts → bindings → ClusterRoles → API resources; the privileged `kserve-module` identity is highlighted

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
- Suited to security reviews because the technical details are precise

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/kserve.md --output-dir=architecture/rhoai-3.7/diagrams
```
