# Architecture Diagrams for vllm-orchestrator-gateway

Generated from: `architecture/rhoai-3.7/vllm-orchestrator-gateway.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `vllm-orchestrator-gateway-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The gateway is a stateless Rust/Axum service. It serves one OpenAI-compatible `POST /{route}/v1/chat/completions` endpoint per configured route on port 8090 over plain HTTP. It forwards each request to the FMS Guardrails Orchestrator with that route's detectors added. The repo defines no CRDs, Kubernetes Services, Ingress or RBAC. The sidecar topology, edge TLS and the TrustyAI Service Operator / service-ca relationships are inferred.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./vllm-orchestrator-gateway-component.mmd) - Listener, route handler, detector injection, fallback rewriter, orchestrator client, config loader
- [Data Flows](./vllm-orchestrator-gateway-dataflow.mmd) - Non-streaming and streaming (SSE) guarded chat completions
- [Dependencies](./vllm-orchestrator-gateway-dependencies.mmd) - Rust crates and platform dependencies

### For Architects
- [C4 Context](./vllm-orchestrator-gateway-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./vllm-orchestrator-gateway-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./vllm-orchestrator-gateway-security-network.mmd) - Visual network topology and trust zones
- [Security Network Diagram (ASCII)](./vllm-orchestrator-gateway-security-network.txt) - Precise text format for SAR submissions, including findings
- [RBAC Visualization](./vllm-orchestrator-gateway-rbac.mmd) - No Kubernetes RBAC; mounted TLS credentials and pass-through authorization

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks. They render automatically.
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
- Suited to security reviews because the technical details are exact

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/vllm-orchestrator-gateway.md --output-dir=architecture/rhoai-3.7/diagrams
```
