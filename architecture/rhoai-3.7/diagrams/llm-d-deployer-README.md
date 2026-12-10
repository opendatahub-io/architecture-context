# Architecture Diagrams for llm-d-deployer

Generated from: `architecture/rhoai-3.7/llm-d-deployer.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-deployer-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: llm-d-deployer is a deprecated Helm chart (`llm-d` v1.0.23). It builds no images. Most runtime workloads (EPP, prefill/decode vLLM, InferencePool, HTTPRoute) are created by the external ModelService controller from preset ConfigMaps. The diagrams show that preset-defined topology. The chart is not a supported RHOAI delivery path. RHOAI ships llm-d through KServe `LLMInferenceService`.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-deployer-component.mmd) - Chart resources, the controller and the per-ModelService resources it generates
- [Data Flows](./llm-d-deployer-dataflow.mmd) - Sequence diagram of P/D inference, ModelService reconciliation and metrics collection
- [Dependencies](./llm-d-deployer-dependencies.mmd) - Subcharts, gateway providers, CRDs and llm-d images

### For Architects
- [C4 Context](./llm-d-deployer-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llm-d-deployer-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-deployer-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./llm-d-deployer-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets and key findings
- [RBAC Visualization](./llm-d-deployer-rbac.mmd) - Service accounts, bindings, roles and permissions

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown inside a ` ```mermaid ` code block. It renders automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-deployer.md
```
