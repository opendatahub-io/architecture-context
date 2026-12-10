# Architecture Diagrams for pipelines-components

Generated from: `architecture/rhoai-3.7/pipelines-components.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `pipelines-components-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: `pipelines-components` is a library of KFP components and pipelines. It has no controller, CRDs, Services or RBAC of its own. The diagrams cover the four images it ships: the `odh-pipelines-components` managed-pipeline init container (run by DSPO next to the KFP API server), and the `odh-automl`, `odh-autorag` and `odh-autorag-inference` runtime images. They also cover the egress made by pipeline step pods at run time, and the user-deployed `agentic-rag` starter kit that the AutoRAG pipeline generates. DSPO, KFP, MLflow, MaaS, KServe and Kubeflow Trainer are external. They appear only where this repository interacts with them.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./pipelines-components-component.mmd) - The wheel, build-time compiler, init container, runtime images, managed pipelines and starter kit
- [Data Flows](./pipelines-components-dataflow.mmd) - Sequence diagram of managed pipeline staging, an AutoRAG optimization run and a starter-kit request
- [Dependencies](./pipelines-components-dependencies.mmd) - Python libraries, internal RHOAI services and external services

### For Architects
- [C4 Context](./pipelines-components-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./pipelines-components-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./pipelines-components-security-network.mmd) - Trust zones, ports, TLS and auth for each hop (editable)
- [Security Network Diagram (ASCII)](./pipelines-components-security-network.txt) - Precise text format for SAR submissions, with secrets, TLS and known risks
- [RBAC Visualization](./pipelines-components-rbac.mmd) - The identities used at runtime (none are defined in this repository) and the resources they access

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/pipelines-components.md
```
