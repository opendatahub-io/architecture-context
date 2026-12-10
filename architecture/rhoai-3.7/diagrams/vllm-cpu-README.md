# Architecture Diagrams for vllm-cpu

Generated from: `architecture/rhoai-3.7/vllm-cpu.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `vllm-cpu-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: vllm-cpu is IBM's downstream fork of vLLM. It builds the CPU-only `odh-vllm-cpu` runtime image for IBM Power (ppc64le) and IBM Z (s390x), and the image is Tech Preview. The repo has no CRDs, Kubernetes manifests or RBAC. KServe deploys the image through the `vllm-cpu-runtime-template` ServingRuntime from odh-model-controller, so ingress, the ServiceAccount, TLS termination and NetworkPolicy belong to the platform. The diagrams show the platform parts as context only. The gRPC server (50051) is shown as not shipped, because the image does not install the `vllm[grpc]` extra.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./vllm-cpu-component.mmd) - The Konflux build path for each architecture, the API server, auth middleware, V1 engine, the optional DP supervisor and the KServe/odh-model-controller deployment chain
- [Data Flows](./vllm-cpu-dataflow.mmd) - Sequence diagram of the non-hermetic image build, model load at startup and an inference request through the RHOAI Gateway
- [Dependencies](./vllm-cpu-dependencies.mmd) - Python/native libraries, the base image, platform dependencies and build-time package indexes

### For Architects
- [C4 Context](./vllm-cpu-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./vllm-cpu-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./vllm-cpu-security-network.mmd) - Trust zones, ports, TLS and auth. Paths that skip the API key and in-cluster bypass are highlighted in red
- [Security Network Diagram (ASCII)](./vllm-cpu-security-network.txt) - Precise text format for SAR submissions: path-level auth, secrets, TLS/FIPS and supply-chain risks
- [RBAC Visualization](./vllm-cpu-rbac.mmd) - Shows that the repo defines no Kubernetes RBAC, then the scope of the application API key, platform auth and the Konflux build binding

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ```` ```mermaid ```` code blocks - renders automatically!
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
- Perfect for security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/vllm-cpu.md --output-dir=architecture/rhoai-3.7/diagrams
```
