# Architecture Diagrams for ogx-distribution

Generated from: `architecture/rhoai-3.7/ogx-distribution.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `ogx-distribution-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: ogx-distribution is a packaging repository. It builds the `odh-ogx-core-rhel9` image for the OGX server (formerly Llama Stack) and defines no CRDs, Services, Routes, NetworkPolicies or RBAC. The OGX operator creates those objects. The diagrams therefore show the container's listening port (8321/TCP, plain HTTP), its env-gated egress, and the application-level OAuth2/ABAC model. They do not show Kubernetes RBAC.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./ogx-distribution-component.mmd) - Build pipeline, image contents, entrypoint, providers and backends
- [Data Flows](./ogx-distribution-dataflow.mmd) - Sequence diagram of container startup, chat/Responses requests, and RAG ingestion/file search
- [Dependencies](./ogx-distribution-dependencies.mmd) - Packaged libraries, platform components and external services (dashed lines are optional or env-gated)

### For Architects
- [C4 Context](./ogx-distribution-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./ogx-distribution-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./ogx-distribution-security-network.mmd) - Visual network topology with trust zones
- [Security Network Diagram (ASCII)](./ogx-distribution-security-network.txt) - Precise text format for SAR submissions, including secrets, auth/ABAC and security observations
- [RBAC / Authorization Visualization](./ogx-distribution-rbac.mmd) - No Kubernetes RBAC; shows the application-level OAuth2 JWT and owner-based ABAC policy

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks to render them.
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
- Use for security reviews, where precise technical detail matters

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/ogx-distribution.md --output-dir=architecture/rhoai-3.7/diagrams
```
