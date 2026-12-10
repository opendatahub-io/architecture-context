# Architecture Diagrams for llama-stack-provider-trustyai-garak

Generated from: `architecture/rhoai-3.7/llama-stack-provider-trustyai-garak.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llama-stack-provider-trustyai-garak-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: Despite its name, this component no longer contains a Llama Stack provider (removed in 0.5.0). It is a Garak red-teaming `FrameworkAdapter` for eval-hub, shipped as a Batch Job image that also serves as the KFP component image. It has no Services, Ingress, listening ports, CRDs or shipped RBAC, so the diagrams show outbound traffic only and the RBAC grants that eval-hub and the operator must provide.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llama-stack-provider-trustyai-garak-component.mmd) - Adapter modules, garak subprocess and the six-step KFP pipeline
- [Data Flows](./llama-stack-provider-trustyai-garak-dataflow.mmd) - Sequence diagram of simple-mode and KFP-mode scans
- [Dependencies](./llama-stack-provider-trustyai-garak-dependencies.mmd) - Python library and platform dependency graph

### For Architects
- [C4 Context](./llama-stack-provider-trustyai-garak-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llama-stack-provider-trustyai-garak-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llama-stack-provider-trustyai-garak-security-network.mmd) - Visual egress topology with trust zones
- [Security Network Diagram (ASCII)](./llama-stack-provider-trustyai-garak-security-network.txt) - Precise text format for SAR submissions, including secrets, credential fallback order and security observations
- [RBAC Visualization](./llama-stack-provider-trustyai-garak-rbac.mmd) - ServiceAccount access that eval-hub / the operator must grant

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llama-stack-provider-trustyai-garak.md --output-dir=architecture/rhoai-3.7/diagrams
```
