# Architecture Diagrams for NeMo-Guardrails

Generated from: `architecture/rhoai-3.7/NeMo-Guardrails.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `nemo-guardrails-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The shipped RHOAI image runs only the main guardrails server (port 8000, plus opt-in metrics on 9464). The hooks server, experimental proxy, Actions server, AlignScore, jailbreak detection and the Rust relay plugin are shown as not started or not shipped. The repo defines no CRDs, Kubernetes Services, Ingress or RBAC; those are expected from the deploying operator (TrustyAI Service Operator, inferred). The application has no authentication on port 8000.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./nemo-guardrails-component.mmd) - Server, rails library, bundled models, and the components that are not started
- [Data Flows](./nemo-guardrails-dataflow.mmd) - Guarded chat completion, check-only evaluation and observability
- [Dependencies](./nemo-guardrails-dependencies.mmd) - Library, platform and external service dependencies

### For Architects
- [C4 Context](./nemo-guardrails-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./nemo-guardrails-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./nemo-guardrails-security-network.mmd) - Visual network topology and trust zones
- [Security Network Diagram (ASCII)](./nemo-guardrails-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./nemo-guardrails-rbac.mmd) - No Kubernetes RBAC; secrets and remote authorization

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/NeMo-Guardrails.md
```
