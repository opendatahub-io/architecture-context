# Architecture Diagrams for kuberay

Generated from: `architecture/rhoai-3.7/kuberay.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `kuberay-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover only the shipped `ray-operator` (image `odh-kuberay-operator-controller-rhel10`) and the operand resources it creates in user namespaces. The apiserver, apiserversdk, dashboard, historyserver/collector, submitter image and dev tools are in the repo but are not built for RHOAI 3.7, so they are left out.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./kuberay-component.mmd) - Upstream reconcilers, RHOAI carry controllers, webhooks, and the resources they create
- [Data Flows](./kuberay-dataflow.mmd) - Sequence diagram of RayCluster creation, dashboard access, RayJob submission and metrics collection
- [Dependencies](./kuberay-dependencies.mmd) - Library and platform dependency graph

### For Architects
- [C4 Context](./kuberay-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./kuberay-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./kuberay-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./kuberay-security-network.txt) - Precise text format for SAR submissions, including webhooks, RBAC, secrets, FIPS and known risks
- [RBAC Visualization](./kuberay-rbac.mmd) - Operator ServiceAccount bindings, ClusterRoles and user-facing roles

## Key Security Observations (from source)

- Operator → Ray dashboard (8265) and Serve proxy (8000) use plaintext HTTP with no auth. Ray mTLS covers only Ray's internal gRPC.
- The Gateway → head-svc 8265 hop is plaintext. TLS terminates at `data-science-gateway`.
- The head NetworkPolicy allows any same-namespace pod on 8265/10001, and 8443 from any source.
- Possible metrics port mismatch: the Service targets 8443, but the binary binds `:8080` by default.
- The operator has broad cluster-wide privileges: secrets, roles, rolebindings, networkpolicies.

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
- **CLI export**: `structurizr-cli export -workspace kuberay-c4-context.dsl -format png`

### ASCII Diagrams (.txt files)
- View in any text editor
- Include in documentation as-is
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/kuberay.md
```
