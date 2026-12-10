# Architecture Diagrams for trainer

Generated from: `architecture/rhoai-3.7/trainer.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `trainer-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: trainer ships two images. The `odh-trainer-operator` module operator reconciles the `Trainer` CR and installs the stack. The `odh-trainer` operand (`kubeflow-trainer-controller-manager`) turns TrainJobs into JobSets. The diagrams cover both. The status server (:10443) and the OptimizationJob/Katib path are feature-gated and off by default, so they appear as dashed edges or `opt` blocks.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./trainer-component.mmd) - Module operator, operand internals, CRDs and the resources they create
- [Data Flows](./trainer-dataflow.mmd) - Sequence diagram of platform enablement, TrainJob execution, OptimizationJob and metrics scraping
- [Dependencies](./trainer-dependencies.mmd) - Library, platform and integration dependency graph

### For Architects
- [C4 Context](./trainer-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./trainer-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./trainer-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./trainer-security-network.txt) - Precise text format for SAR submissions, with RBAC, NetworkPolicies, secrets and known risks
- [RBAC Visualization](./trainer-rbac.mmd) - Operator, operand and end-user roles and bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown inside a ```` ```mermaid ```` code block. It renders automatically.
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/trainer.md --output-dir=architecture/rhoai-3.7/diagrams
```
