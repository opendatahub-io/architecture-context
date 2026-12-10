# Architecture Diagrams for distributed-workloads

Generated from: `architecture/rhoai-3.7/distributed-workloads.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `distributed-workloads-README.md` so it does not overwrite the shared `README.md` in this directory, which indexes the platform diagrams.

**Scope**: On `rhoai-3.7`, this repository ships only container images (`odh-th-torch-{cpu,cuda,rocm}-py312`). It defines no CRDs, Services, Routes, RBAC or NetworkPolicies. The Kubeflow Trainer and Notebook controllers own those resources. In the diagrams, the E2E tests, Ray image sources, benchmarks and the example/workshop manifests are drawn with dashed outlines or in their own "not shipped" sections.

## Available Diagrams

Mermaid diagrams are `.mmd` source files. You can view them with GitHub or GitLab's built-in Mermaid rendering, or edit them at https://mermaid.live.

### For Developers
- [Component Structure](./distributed-workloads-component.mmd): image build chain, the three image variants, the dual-mode entrypoint, the MPI/SSH layer and which components consume the images
- [Data Flows](./distributed-workloads-dataflow.mmd): sequence diagram of workbench mode, a Trainer v2 TrainJob, and an MPI TrainJob
- [Dependencies](./distributed-workloads-dependencies.mmd): base images, the Python stack, image consumers and test-only dependencies

### For Architects
- [C4 Context](./distributed-workloads-c4-context.dsl): system context and containers in Structurizr DSL
- [Component Overview](./distributed-workloads-component.mmd): high-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./distributed-workloads-security-network.mmd): visual network topology with trust zones
- [Security Network Diagram (ASCII)](./distributed-workloads-security-network.txt): precise text format for SAR submissions. Includes secrets, crypto/FIPS notes, known risks and the demo-only resources
- [RBAC Visualization](./distributed-workloads-rbac.mmd): the shipped images define no RBAC. Shows the runtime identities and the example/workshop-only bindings

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: paste the source into a markdown ```` ```mermaid ```` code block and it renders automatically
- **Live editor**: https://mermaid.live

**Manual PNG generation**:
```bash
npm install -g @mermaid-js/mermaid-cli
PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome mmdc -i diagram.mmd -o diagram.png -w 3000
```

### C4 Diagrams (.dsl files)
- **Structurizr Lite**: `docker run -p 8080:8080 -v .:/usr/local/structurizr structurizr/lite`
- **CLI export**: `structurizr-cli export -workspace distributed-workloads-c4-context.dsl -format png`

### ASCII Diagrams (.txt files)
- Open in any text editor, or include as-is in security documentation

## Updating Diagrams

```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/distributed-workloads.md --output-dir=architecture/rhoai-3.7/diagrams
```
