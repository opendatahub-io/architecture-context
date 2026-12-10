# Architecture Diagrams for odh-cli

Generated from: `architecture/rhoai-3.7/odh-cli.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `odh-cli-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: odh-cli (shipped in RHOAI as `rhai-cli`, binary name `kubectl-odh`) is a client-side CLI and an ad-hoc container image. It has no in-cluster workload, Services, Ingress, CRDs or shipped RBAC. The diagrams show the CLI acting with the caller's kubeconfig identity, the cluster resources it reads and mutates, and its few non-API egress paths (TrustyAI Routes and the optional odh-gitops fetch). The RBAC diagram shows inferred permission needs, not shipped manifests.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./odh-cli-component.mmd) - Supported and hidden commands, client layer, and resources touched
- [Data Flows](./odh-cli-dataflow.mmd) - Sequence diagram of lint, migrate and deps install flows
- [Dependencies](./odh-cli-dependencies.mmd) - Go library and platform dependency graph

### For Architects
- [C4 Context](./odh-cli-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./odh-cli-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./odh-cli-security-network.mmd) - Visual network topology with risk highlights (editable)
- [Security Network Diagram (ASCII)](./odh-cli-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, FIPS and findings
- [RBAC Visualization](./odh-cli-rbac.mmd) - Caller permissions inferred from source (the CLI ships no RBAC)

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/odh-cli.md
```
