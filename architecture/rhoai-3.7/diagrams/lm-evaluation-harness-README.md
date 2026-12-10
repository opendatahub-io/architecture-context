# Architecture Diagrams for lm-evaluation-harness

Generated from: `architecture/rhoai-3.7/lm-evaluation-harness.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). lm-evaluation-harness ships a single batch Job image (`odh-ta-lmes-job-rhel9`) that is launched by trustyai-service-operator (`LMEvalJob`, CLI path) and eval-hub (`main.py` adapter path). It has no listeners, Services, CRDs or RBAC of its own. The RBAC diagram shows the orchestrator-owned ServiceAccounts and the credentials the image consumes.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./lm-evaluation-harness-component.mmd) - Image contents (adapter, CLI, lm_eval engine, helper scripts) and orchestrators
- [Data Flows](./lm-evaluation-harness-dataflow.mmd) - EvalHub adapter flow and TrustyAI LMEvalJob CLI flow
- [Dependencies](./lm-evaluation-harness-dependencies.mmd) - Python/RPM deps from the hermetic Konflux lock, platform integrations, external services

### For Architects
- [C4 Context](./lm-evaluation-harness-c4-context.dsl) - System context and containers (Structurizr)
- [Component Overview](./lm-evaluation-harness-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./lm-evaluation-harness-security-network.mmd) - Trust zones and egress paths (visual)
- [Security Network Diagram (ASCII)](./lm-evaluation-harness-security-network.txt) - Precise text format for SAR submissions, including secrets, crypto and supply-chain notes
- [RBAC Visualization](./lm-evaluation-harness-rbac.mmd) - Orchestrator-owned ServiceAccounts and consumed credentials

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; they render automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/lm-evaluation-harness.md --output-dir=architecture/rhoai-3.7/diagrams
```
