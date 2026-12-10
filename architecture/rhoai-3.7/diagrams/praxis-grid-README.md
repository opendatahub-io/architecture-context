# Architecture Diagrams for praxis-grid

Generated from: `architecture/rhoai-3.7/praxis-grid.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `praxis-grid-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: praxis-grid (AI Grid Network, branded "Praxis Grid") is a multi-site control plane. The diagrams show one site. Every site runs the same topology, and peer sites connect only over SWIM gossip (7946/UDP) and mTLS signals (9091/TCP). The operator stays outside the inference request path. The optional services (grid-enrollment, grid-gateway, grid-overlay-sync, grid-fleet-dashboard) are shown separately from the core operator. grid-mock-providers is test/demo only.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./praxis-grid-component.mmd) - Operator internals, optional services, CRDs and published ConfigMaps
- [Data Flows](./praxis-grid-dataflow.mmd) - Sequence diagram of overlay publication, cross-site signals, inference routing and site enrollment/rotation
- [Dependencies](./praxis-grid-dependencies.mmd) - Rust crate, platform and peer dependency graph

### For Architects
- [C4 Context](./praxis-grid-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./praxis-grid-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./praxis-grid-security-network.mmd) - Trust zones, LoadBalancer/Route exposure, mTLS and SWIM hops
- [Security Network Diagram (ASCII)](./praxis-grid-security-network.txt) - Precise text format for SAR submissions, with RBAC, VAPs, Secrets, FIPS and key risks
- [RBAC Visualization](./praxis-grid-rbac.mmd) - grid-operator ServiceAccount bindings, permissions and VAP guards

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks. They render automatically.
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
- Use for security reviews, where precise technical details matter

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/praxis-grid.md --output-dir=architecture/rhoai-3.7/diagrams
```
