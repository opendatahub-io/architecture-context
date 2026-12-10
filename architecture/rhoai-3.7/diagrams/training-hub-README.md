# Architecture Diagrams for training-hub

Generated from: `architecture/rhoai-3.7/training-hub.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `training-hub-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: training-hub is a pip-installed Python library and `thub` CLI. It has no Kubernetes manifests, CRDs, Services, controllers, RBAC or container images. The diagrams show it running inside a host pod (Kubeflow Trainer TrainJob or workbench, inferred), the backends it delegates to, and the client egress it makes to object storage, the Hugging Face Hub, LLM APIs and experiment trackers.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./training-hub-component.mmd) - Registry, algorithms, backend adapters, callbacks, checkpointing
- [Data Flows](./training-hub-dataflow.mmd) - Distributed SFT/OSFT with checkpoint mirroring, preemption and resume, GRPO via verl, GEPA
- [Dependencies](./training-hub-dependencies.mmd) - Python core/optional extras and platform dependency graph

### For Architects
- [C4 Context](./training-hub-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./training-hub-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./training-hub-security-network.mmd) - Egress, plaintext torch.distributed traffic, and PVC trust
- [Security Network Diagram (ASCII)](./training-hub-security-network.txt) - Precise text format for SAR submissions (secrets, crypto, code-execution paths)
- [RBAC Visualization](./training-hub-rbac.mmd) - No shipped RBAC; credentials taken from the environment and filesystem trust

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
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/training-hub.md --output-dir=architecture/rhoai-3.7/diagrams
```
