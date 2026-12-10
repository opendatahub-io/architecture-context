# Architecture Diagrams for trustyai-explainability

Generated from: `architecture/rhoai-3.7/trustyai-explainability.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `trustyai-explainability-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the Java/Quarkus `explainability-service` (`odh-trustyai-service` image) and the libraries it bundles. The RHOAI 3.7 operator bundle ships only the Python rewrite (`odh-trustyai-service-py-rhel9`), so this Java service looks legacy or transitional in 3.7. The security diagrams show both the operator deployment topology (3.7 template) and the legacy in-repo kustomize manifests. Explainer endpoints and their gRPC egress are shown as dashed lines because the `rhoai` profile turns them off.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./trustyai-explainability-component.mmd) - Ingestion endpoints, metric API, scheduler/publisher, pluggable storage and libraries
- [Data Flows](./trustyai-explainability-dataflow.mmd) - Sequence diagram of ModelMesh and KServe ingestion, metric scheduling and scraping, and explainer predictions (ODH only)
- [Dependencies](./trustyai-explainability-dependencies.mmd) - Library, platform and backing-service dependency graph

### For Architects
- [C4 Context](./trustyai-explainability-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./trustyai-explainability-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./trustyai-explainability-security-network.mmd) - Visual network topology with trust zones (editable)
- [Security Network Diagram (ASCII)](./trustyai-explainability-security-network.txt) - Precise text format for SAR submissions, including RBAC, secrets, FIPS and known risks
- [RBAC Visualization](./trustyai-explainability-rbac.mmd) - Legacy ClusterRole/Binding and runtime proxy auth

## Key Security Observations (from source)

- The application has no authentication of its own. All access control comes from kube-rbac-proxy sidecars that the operator adds.
- The ingestion paths `/consumer/kserve/v2` and `/` are deliberately unauthenticated on the internal TLS proxy (4443). Any pod that can reach that port can inject inference records, and operator-managed NetworkPolicy is the only control.
- The ports don't line up. The 3.7 operator template points kube-rbac-proxy at 8081 (the Python app), but the Java app listens on 8080 and also declares `ssl-port=4443`, which clashes with the internal-tls-proxy sidecar.
- The legacy manifest exposes a plaintext Route with no auth, and its ClusterRole grants ConfigMap CRUD in every namespace.
- Explainer gRPC egress uses plaintext (`usePlaintext()`). It is limited to dot-free, namespace-local service names, and it is off in RHOAI.
- MinIO credentials come from plain config properties. The default DB credentials are `quarkus`/`quarkus`.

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
- **CLI export**: `structurizr-cli export -workspace diagram.dsl -format png`

### ASCII Diagrams (.txt files)
- View in any text editor
- Include in documentation as-is
- Suited to security reviews (precise technical details)

## Updating Diagrams

To regenerate after architecture changes:
```bash
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/trustyai-explainability.md --output-dir=architecture/rhoai-3.7/diagrams
```
