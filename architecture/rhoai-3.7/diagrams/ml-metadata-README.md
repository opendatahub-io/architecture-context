# Architecture Diagrams for ml-metadata

Generated from: `architecture/rhoai-3.7/ml-metadata.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `ml-metadata-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./ml-metadata-component.mmd) - gRPC server, MetadataStore, metadata sources and backends
- [Data Flows](./ml-metadata-dataflow.mmd) - Startup/schema init, pipeline lineage recording and dashboard reads
- [Dependencies](./ml-metadata-dependencies.mmd) - Statically linked libraries and platform integrations

### For Architects
- [C4 Context](./ml-metadata-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./ml-metadata-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./ml-metadata-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./ml-metadata-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./ml-metadata-rbac.mmd) - No Kubernetes RBAC. Shows the unauthenticated gRPC surface and the credentials the server consumes

## Source Coverage Notes

- The repository has no Kubernetes manifests. The Service (`ds-pipeline-metadata-grpc-<dspa>`), the Envoy proxy and the MariaDB database are deployed by DSPO. Those details come from the `data-science-pipelines` architecture document.
- The server defines no ClusterRoles or RoleBindings and does not call the Kubernetes API, so the RBAC diagram shows application-level access instead.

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/ml-metadata.md
```
