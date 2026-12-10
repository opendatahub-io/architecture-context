# Architecture Diagrams for training_hub

Generated from: `architecture/rhoai-3.7/training_hub.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `training_hub-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./training_hub-component.mmd) - Public API, CLI, registry, algorithm backends and out-of-process execution
- [Data Flows](./training_hub-dataflow.mmd) - Multi-node SFT/OSFT, verl GRPO and GEPA flows
- [Dependencies](./training_hub-dependencies.mmd) - Required deps, optional extras and platform integrations

### For Architects
- [C4 Context](./training_hub-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./training_hub-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./training_hub-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./training_hub-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./training_hub-rbac.mmd) - No RBAC defined; identity inherited from the hosting pod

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/training_hub.md
```
