# Architecture Diagrams for llm-d-pd-utils

Generated from: `architecture/rhoai-3.7/llm-d-pd-utils.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `llm-d-pd-utils-README.md` because `README.md` in this directory indexes the platform diagrams.

`llm-d-pd-utils` is out-of-band diagnostics and benchmarking tooling for llm-d prefill/decode disaggregation. RHOAI does not deploy it. It has no CRDs, controllers or shipped RBAC, so the RBAC diagram shows the operator permissions the tools need (inferred), not shipped manifests.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-pd-utils-component.mmd) - Preflight script, networking test runner, NIXL benchmark image and Agent Skills
- [Data Flows](./llm-d-pd-utils-dataflow.mmd) - Preflight pause/release, RDMA perftest, NCCL over SSH and NIXL benchmark flows
- [Dependencies](./llm-d-pd-utils-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-pd-utils-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-pd-utils-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-pd-utils-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-pd-utils-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-pd-utils-rbac.mmd) - Effective operator permissions and in-pod auth surfaces

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks
- **Live editor**: https://mermaid.live (paste code, edit, export)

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
- Suitable for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-pd-utils.md
```
