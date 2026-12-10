# Architecture Diagrams for openshell-dashboard

Generated from: `architecture/rhoai-3.7/openshell-dashboard.md`
Date: 2026-12-10

**Note**: Diagram filenames use base component name without version (directory is already versioned). This index is named `openshell-dashboard-README.md` because `README.md` in this directory indexes the platform diagrams.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./openshell-dashboard-component.mmd) - oauth2-proxy sidecar, BFF, SPA, SDK and raw gRPC clients, gateway-managed resources
- [Data Flows](./openshell-dashboard-dataflow.mmd) - Sign-in/API request, interactive terminal and binary upload flows
- [Dependencies](./openshell-dashboard-dependencies.mmd) - Component dependency graph

### For Architects
- [C4 Context](./openshell-dashboard-c4-context.dsl) - System context in C4 format (Structurizr)
- [Component Overview](./openshell-dashboard-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./openshell-dashboard-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./openshell-dashboard-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./openshell-dashboard-rbac.mmd) - No Kubernetes RBAC; authorization delegated to the OpenShell gateway

## Key Security Points

- The BFF does not validate tokens (ADR 0002). The network path to port 8080 is the trust boundary, enforced in the Helm chart by a loopback bind, a Service that exposes only 4180, and a NetworkPolicy.
- Plaintext gRPC to the gateway is possible with `grpc://`/`http://` URLs, which would send bearer tokens unencrypted. The chart defaults to TLS.
- The repo has no RHOAI deployment manifests. The diagrams show the upstream Helm chart topology.

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks; they render automatically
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/openshell-dashboard.md
```
