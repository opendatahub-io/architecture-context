# Architecture Diagrams for llm-d

Generated from: `architecture/rhoai-3.7/llm-d.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: llm-d is a composition repository (guides, Kustomize/Helm recipes and auxiliary images). It defines no CRDs, controllers or servers. The diagrams show the reference topology the guides deploy, using their default settings: plaintext and unauthenticated. The runtime pieces come from other projects (llm-d-router EPP, vLLM, Gateway providers, GAIE). In RHOAI, KServe LLMInferenceService renders the equivalent resources and adds auth and TLS. That layer is not shown here.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-component.mmd) - Guides, recipes, images and helpers, plus the runtime resources and consumed CRDs they produce
- [Data Flows](./llm-d-dataflow.mmd) - Sequence diagram of optimized-baseline inference, P/D disaggregation and KEDA autoscaling on OpenShift
- [Dependencies](./llm-d-dependencies.mmd) - Required and optional external, llm-d-internal and OpenShift dependencies

### For Architects
- [C4 Context](./llm-d-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llm-d-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./llm-d-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, multi-tenancy and risks
- [RBAC Visualization](./llm-d-rbac.mmd) - Guide and helper RBAC; the interactive-pod Role is highlighted as effectively namespace-admin

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks. GitHub and GitLab render them automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d.md --output-dir=architecture/rhoai-3.7/diagrams
```
