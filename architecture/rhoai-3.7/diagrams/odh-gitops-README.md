# Architecture Diagrams for odh-gitops

Generated from: `architecture/rhoai-3.7/odh-gitops.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `odh-gitops-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: odh-gitops is a GitOps configuration repository (Kustomize and Helm). It ships no binary of its own. On OpenShift it installs operators through OLM, so operator RBAC comes from bundle CSVs. On xKS (AKS, EKS, CoreWeave) the `rhai-on-xks-chart` is the only deployment manifest for the RHAI operator, its cloud manager, RBAC, webhook Service and TLS bootstrapping. The diagrams cover both install paths and the optional AI Grid (Praxis) runtime.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./odh-gitops-component.mmd) - Kustomize layer, OpenShift chart and xKS chart, plus the resources and operators each one produces
- [Data Flows](./odh-gitops-dataflow.mmd) - Sequence diagram of the OpenShift install, xKS install with hooks, xKS inference and AI Grid cross-site inference
- [Dependencies](./odh-gitops-dependencies.mmd) - Install tooling, target platforms, required and conditional operator dependencies

### For Architects
- [C4 Context](./odh-gitops-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./odh-gitops-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./odh-gitops-security-network.mmd) - Trust zones for xKS, OpenShift and AI Grid, with plaintext and unauthenticated paths highlighted
- [Security Network Diagram (ASCII)](./odh-gitops-security-network.txt) - Precise text format for SAR submissions, including the RBAC summary, secrets and key risks
- [RBAC Visualization](./odh-gitops-rbac.mmd) - RBAC shipped by the xKS chart (rhai-operator, cloud manager, hooks, Praxis)

## Key Security Observations

- xKS inference and MaaS Gateways always expose a plaintext HTTP :80 listener on a cloud LoadBalancer next to HTTPS :443.
- rhai-operator metrics are served on 0.0.0.0:8080 with `--metrics-secure=false`. No NetworkPolicy protects them.
- `rhai-operator-role` grants `*` on RBAC objects, plus `pods/exec`, secrets, CRDs and webhook configurations. In practice it is cluster-admin equivalent.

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
- Suited to security reviews because the technical details are exact

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/odh-gitops.md --output-dir=architecture/rhoai-3.7/diagrams
```
