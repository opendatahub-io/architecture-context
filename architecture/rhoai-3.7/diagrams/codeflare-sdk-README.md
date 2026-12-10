# Architecture Diagrams for codeflare-sdk

Generated from: `architecture/rhoai-3.7/codeflare-sdk.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `codeflare-sdk-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: codeflare-sdk is a client-side Python library. It has no in-cluster workload, Services, Ingress, CRDs or shipped RBAC. The diagrams show the SDK running with the end user's identity and the platform resources it creates or reads. Test fixtures (MinIO, test RBAC) appear only in the ASCII security notes.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./codeflare-sdk-component.mmd) - SDK modules and the resources they create or read
- [Data Flows](./codeflare-sdk-dataflow.mmd) - Sequence diagram of cluster creation with mTLS, dashboard job submission and RayJob submission
- [Dependencies](./codeflare-sdk-dependencies.mmd) - Python and platform dependency graph

### For Architects
- [C4 Context](./codeflare-sdk-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./codeflare-sdk-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./codeflare-sdk-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./codeflare-sdk-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets and risks
- [RBAC Visualization](./codeflare-sdk-rbac.mmd) - User permissions inferred from source (the SDK ships no RBAC)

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/codeflare-sdk.md
```
