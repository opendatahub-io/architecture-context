# Architecture Diagrams for praxis-ai-grid-operator

Generated from: `architecture/rhoai-3.7/praxis-ai-grid-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `praxis-ai-grid-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the three RHOAI 3.7 Konflux images built from this repository: `grid-operator` (control plane), `enrollment` (optional hub-side grid CA signer) and `grid-gateway` (data plane). The `overlay-sync` sidecar appears as a dashed node because Konflux does not build it on this branch. Test and dev crates (`fleet-dashboard`, `mock-providers`, `status-harness`, `xtask`) are left out. The experimental `AgentToAgentProvider` CRD is shown as opt-in. Network and RBAC details follow the OpenShift overlay (`deploy/overlays/openshift/`). The security diagrams highlight the main finding: the operator and enrollment images ship rustls/ring crypto, which is not FIPS-validated.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./praxis-ai-grid-operator-component.mmd) - Operator subsystems (reconcilers, SWIM/CRDT, scoring, overlay publisher, leader election, signals, enrollment client), CRDs, written resources and operands
- [Data Flows](./praxis-ai-grid-operator-dataflow.mmd) - Sequence diagram of site enrollment and renewal, provider state propagation and overlay publication, signal polling, and the inference data path
- [Dependencies](./praxis-ai-grid-operator-dependencies.mmd) - Runtime and library dependencies and platform integrations

### For Architects
- [C4 Context](./praxis-ai-grid-operator-c4-context.dsl) - System context and container view in C4 format (Structurizr)
- [Component Overview](./praxis-ai-grid-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./praxis-ai-grid-operator-security-network.mmd) - Trust zones (site, peer sites, hub, backends), LoadBalancer Services, and the ports, encryption and auth for each hop
- [Security Network Diagram (ASCII)](./praxis-ai-grid-operator-security-network.txt) - Precise text format for SAR submissions, with RBAC, admission guards, secrets, FIPS findings and isolation gaps
- [RBAC Visualization](./praxis-ai-grid-operator-rbac.mmd) - ServiceAccounts → bindings → roles → resources, with the two ValidatingAdmissionPolicies

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown inside ```` ```mermaid ```` code blocks. It renders automatically.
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
- Suited to security reviews because the technical details are precise

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/praxis-ai-grid-operator.md
```
