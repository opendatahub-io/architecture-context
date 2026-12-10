# Architecture Diagrams for llm-d-autoscaling

Generated from: `architecture/rhoai-3.7/llm-d-autoscaling.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `llm-d-autoscaling-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: On `main`, llm-d-autoscaling ships no in-cluster service. The recommended path is KEDA (Custom Metrics Autoscaler) reading Prometheus directly, configured by the KEDA blueprints in `benchmark/config/scenarios/`. The repo also contains a benchmark test bed and the read-only `scaling-advisor` workstation CLI. The deprecated Workload-Variant-Autoscaler (WVA) controller in `legacy/` (v0.9.0) is frozen and awaiting removal. It is shown with grey or dashed styling, and its RBAC, Services and network paths describe `v0.9.0`-era WVA rather than anything `main` ships.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./llm-d-autoscaling-component.mmd) - Main-branch artifacts (blueprints, test bed, advisor) and the legacy WVA reconcilers and engines
- [Data Flows](./llm-d-autoscaling-dataflow.mmd) - KEDA blueprint scaling, legacy WVA saturation loop, scale-from-zero/Coordinator, scaling-advisor
- [Dependencies](./llm-d-autoscaling-dependencies.mmd) - External, legacy Go and platform dependency graph

### For Architects
- [C4 Context](./llm-d-autoscaling-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./llm-d-autoscaling-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./llm-d-autoscaling-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./llm-d-autoscaling-security-network.txt) - Precise text format for SAR submissions, with RBAC, secrets and security observations
- [RBAC Visualization](./llm-d-autoscaling-rbac.mmd) - Legacy WVA service accounts, bindings and permissions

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
- Suited to security reviews because the technical details are precise

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/llm-d-autoscaling.md --output-dir=architecture/rhoai-3.7/diagrams
```
