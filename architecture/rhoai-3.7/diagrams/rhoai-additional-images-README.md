# Architecture Diagrams for rhoai-additional-images

Generated from: `architecture/rhoai-3.7/rhoai-additional-images.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `rhoai-additional-images-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: rhoai-additional-images is a placeholder repository. On branch `rhoai-3.7` (commit `44794b3`) it contains only `README.md` and lists no images. It has no workloads, Services, Ingress, CRDs, RBAC or Secrets. These diagrams record that empty state, plus the intended build-time link to the RHOAI release / mirror-set tooling.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./rhoai-additional-images-component.mmd) - Repository contents and intended image list
- [Data Flows](./rhoai-additional-images-dataflow.mmd) - The intended build-time flow (currently carries no data)
- [Dependencies](./rhoai-additional-images-dependencies.mmd) - Inferred link to RHOAI-Build-Config and release tooling

### For Architects
- [C4 Context](./rhoai-additional-images-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./rhoai-additional-images-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./rhoai-additional-images-security-network.mmd) - Shows that there is no runtime network surface
- [Security Network Diagram (ASCII)](./rhoai-additional-images-security-network.txt) - Text format for SAR submissions, including FIPS, hermeticity and supply-chain notes
- [RBAC Visualization](./rhoai-additional-images-rbac.mmd) - No RBAC is shipped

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/rhoai-additional-images.md
```
