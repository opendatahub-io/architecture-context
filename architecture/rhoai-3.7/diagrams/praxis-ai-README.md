# Architecture Diagrams for praxis-ai

Generated from: `architecture/rhoai-3.7/praxis-ai.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `praxis-ai-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The praxis-ai repository ships no Kubernetes manifests (no Services, Routes, NetworkPolicies, RBAC, or Secrets) and defines no CRDs. Network and security diagrams use the container ports, the default config, and the documented egress. The RBAC diagram shows application-level authorization instead of Kubernetes RBAC.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./praxis-ai-component.mmd) - Server, filter registry, filter/API/store crates, Praxis core runtime
- [Data Flows](./praxis-ai-dataflow.mmd) - Chat Completions/Messages inference, llm-d endpoint picking, stateful Responses with agentic MCP loop
- [Dependencies](./praxis-ai-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./praxis-ai-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./praxis-ai-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./praxis-ai-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./praxis-ai-security-network.txt) - Precise text format for SAR submissions
- [RBAC / Authorization Visualization](./praxis-ai-rbac.mmd) - No Kubernetes RBAC; application-level authorization

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks - renders automatically!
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
- Perfect for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/praxis-ai.md
```
