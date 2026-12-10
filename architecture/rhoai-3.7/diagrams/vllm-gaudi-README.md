# Architecture Diagrams for vllm-gaudi

Generated from: `architecture/rhoai-3.7/vllm-gaudi.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `vllm-gaudi-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: vllm-gaudi is a vLLM hardware plugin shipped as the `odh-vllm-gaudi-rhel9` container image. The repository has no CRDs, Services, Ingress, RBAC or Secrets. Exposure, TLS and auth come from the consuming KServe runtime (`csr-kserve-vllm-gaudi`) and the platform gateway; the diagrams mark those values as platform-defined.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./vllm-gaudi-component.mmd) - Plugin modules inside the image and how vLLM loads them
- [Data Flows](./vllm-gaudi-dataflow.mmd) - Inference request flow and multi-HPU / disaggregated flows
- [Dependencies](./vllm-gaudi-dependencies.mmd) - Upstream, Habana and platform dependencies

### For Architects
- [C4 Context](./vllm-gaudi-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./vllm-gaudi-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./vllm-gaudi-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./vllm-gaudi-security-network.txt) - Precise text format for SAR submissions, including FIPS and hermeticity notes
- [RBAC Visualization](./vllm-gaudi-rbac.mmd) - Shows that no RBAC is shipped; identity comes from the platform

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks - renders automatically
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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/vllm-gaudi.md
```
