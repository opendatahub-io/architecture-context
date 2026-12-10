# Architecture Diagrams for rhai-db-operator

Generated from: `architecture/rhoai-3.7/rhai-db-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `rhai-db-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Naming note**: The same component appears under three names: `rhai-db-operator` (repo and image labels), `odh-db-operator-*` (Konflux image `quay.io/rhoai/odh-db-operator-rhel9` and kustomize/chart resources) and `opendatahub-db-operator` (upstream and Go module).

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./rhai-db-operator-component.mmd) - The four reconcilers, CRDs, Internal PostgreSQL operand resources and connection Secrets
- [Data Flows](./rhai-db-operator-dataflow.mmd) - Sequence diagram of module enablement, Internal provider reconciliation, claim provisioning/consumption and metrics scrape
- [Dependencies](./rhai-db-operator-dependencies.mmd) - Library and platform dependency graph

### For Architects
- [C4 Context](./rhai-db-operator-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./rhai-db-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./rhai-db-operator-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./rhai-db-operator-security-network.txt) - Precise text format for SAR submissions, including RBAC, NetworkPolicies, secrets, FIPS and known risks
- [RBAC Visualization](./rhai-db-operator-rbac.mmd) - Operator and collector ServiceAccount bindings, ClusterRoles and the runtime-applied `internal-provider-writer` operand role

## Key Security Observations (from source)

- The webhook server on 9443 is enabled by default with a cert-manager certificate, but no admission or conversion handlers are registered.
- The manager ClusterRole holds CRD create/delete, cluster-wide Secret CRUD and ClusterRole create/delete, because the operator installs its own infrastructure CRDs at runtime.
- Internal PostgreSQL isolation works per namespace: the generated NetworkPolicy admits any pod in a namespace that has a provisioned claim. Per-claim PostgreSQL roles are the final barrier.
- For External providers, `verify-ca` validates the CA chain but not the hostname, and `require` without a CA is encrypted but does not authenticate the server.
- The Internal backend is single-replica with no backup, and its PVC is retained after deletion.
- The metrics server falls back to an in-memory self-signed `localhost` cert if the service-ca Secret is missing.

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; it renders automatically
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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/rhai-db-operator.md --output-dir=architecture/rhoai-3.7/diagrams
```
