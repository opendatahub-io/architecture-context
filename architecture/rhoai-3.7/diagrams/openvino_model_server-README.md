# Architecture Diagrams for openvino_model_server

Generated from: `architecture/rhoai-3.7/openvino_model_server.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `openvino_model_server-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the OpenVINO Model Server (OVMS) runtime image that RHOAI 3.7 ships (`quay.io/rhoai/odh-openvino-model-server-rhel9`). The image is built hermetically by Konflux from prebuilt `el9ai` RPMs (OVMS/OpenVINO 2026.4.0) and does not compile the repository's C++ source. OVMS defines no CRDs and no Kubernetes RBAC. KServe deploys it through the `kserve-ovms` ServingRuntime template, which odh-model-controller owns. The `extras/` manifests and the NGINX mTLS sidecar are upstream reference examples and are marked as not shipped. gRPC ports differ by source: 8001 in the reference ServingRuntime and 8033 in the platform template (overlay 0014). The diagrams use 8001.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./openvino_model_server-component.mmd) - The `ovms` process (gRPC/REST servers, model manager, MediaPipe graphs, filesystem backends, pull module), its native libraries, and how KServe deploys it
- [Data Flows](./openvino_model_server-dataflow.mmd) - Sequence diagram of model loading, KServe v2 REST inference, OpenAI `/v3` generation and KServe v2 gRPC inference
- [Dependencies](./openvino_model_server-dependencies.mmd) - `el9ai` RPMs, hash-pinned wheels, the AIPCC base, platform integrations and egress targets

### For Architects
- [C4 Context](./openvino_model_server-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./openvino_model_server-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./openvino_model_server-security-network.mmd) - Trust zones, ports, encryption and auth per hop. Plaintext, unauthenticated listeners are highlighted
- [Security Network Diagram (ASCII)](./openvino_model_server-security-network.txt) - Precise text format for SAR submissions, with auth, secrets, TLS/FIPS, known risks and supply-chain notes
- [RBAC Visualization](./openvino_model_server-rbac.mmd) - Shows that no Kubernetes RBAC is defined, plus application-level access control (static API key on `/v3` only) and process-wide credentials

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
- Suited to security reviews because the technical details are exact

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/openvino_model_server.md --output-dir=architecture/rhoai-3.7/diagrams
```
