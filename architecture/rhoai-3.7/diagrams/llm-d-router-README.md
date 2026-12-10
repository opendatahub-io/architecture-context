# Architecture Diagrams for llm-d-router

Generated from: `architecture/rhoai-3.7/llm-d-router.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `llm-d-router-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-router-component.mmd) - EPP (ext_proc server, plugin pipeline, read-only watchers, KV-events subscriber), pd-sidecar and coordinator
- [Data Flows](./llm-d-router-dataflow.mmd) - Gateway-mode request, P/D disaggregation, EPP state collection and Coordinator E/P/D pipeline
- [Dependencies](./llm-d-router-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./llm-d-router-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./llm-d-router-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-router-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./llm-d-router-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./llm-d-router-rbac.mmd) - RBAC permissions and bindings

## Source Coverage Notes

- The source analysis is of the upstream `llm-d/llm-d-router` `main` branch (b1cf514). It has no RHOAI overlays or `.konflux` build files. In RHOAI, KServe `LLMInferenceService` deploys the EPP.
- Names in angle brackets in the source, such as `<epp>` and `<release>`, are Helm template values. The Mermaid diagrams drop the brackets.
- Security-relevant defaults shown in the diagrams:
  - ext_proc, the sidecar and the coordinator have no caller authentication by default.
  - The sidecar SSRF allowlist is off by default.
  - `InsecureSkipVerify` is on by default for model-server metrics, DCGM and the Istio DestinationRule toward the EPP.

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-router.md --output-dir=architecture/rhoai-3.7/diagrams
```
