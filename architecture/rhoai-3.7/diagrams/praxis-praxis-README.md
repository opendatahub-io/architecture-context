# Architecture Diagrams for praxis-praxis

Generated from: `architecture/rhoai-3.7/praxis-praxis.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `praxis-praxis-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: Praxis (`praxis-proxy/praxis`, v0.8.0, upstream `main`) is a Rust proxy framework and server binary built on a Pingora fork. The repository has no Kubernetes manifests, CRDs, RBAC or Secrets. The diagrams show the container/process view: proxy listener on 8080/TCP, health/metrics on 127.0.0.1:9902/TCP, and an optional unauthenticated loopback-only admin `/api/*` listener. The AI gateway (`praxis-ai`) is a downstream consumer and is outside this repository.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./praxis-praxis-component.mmd) - Crate layout, runtime filter pipeline, listeners and backends
- [Data Flows](./praxis-praxis-dataflow.mmd) - Sequence diagram of proxied requests, health/metrics scrape and trace export
- [Dependencies](./praxis-praxis-dependencies.mmd) - Rust crate, crypto and platform dependency graph

### For Architects
- [C4 Context](./praxis-praxis-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./praxis-praxis-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./praxis-praxis-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./praxis-praxis-security-network.txt) - Precise text format for SAR submissions, including secrets, FIPS and key risks
- [RBAC Visualization](./praxis-praxis-rbac.mmd) - Shows there is no Kubernetes RBAC, and the application-level access controls and `insecure_options` gates used instead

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/praxis-praxis.md --output-dir=architecture/rhoai-3.7/diagrams
```
