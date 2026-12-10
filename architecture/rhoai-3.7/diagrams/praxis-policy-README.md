# Architecture Diagrams for praxis-policy

Generated from: `architecture/rhoai-3.7/praxis-policy.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `praxis-policy-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: praxis-policy (the Praxis Policy Engine, PPE) is a Rust library workspace, not a deployed workload. In RHOAI 3.7 it runs inside the Praxis gateway's `policy` filter. It has no listeners, CRDs, Services, RBAC manifests or container images. Its network surface is the outbound calls made by the builtins that the host enables, sent through the host-injected `HttpTransport`: OIDC IdP, Kubernetes API, Vault, Valkey, metadata sources and the experimental Limitador. The diagrams show the Praxis gateway as the host. The RBAC diagram shows permissions that the host deployment must grant; they are not defined in this repository.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./praxis-policy-component.mmd) - Crate layout (facade, core, APL, runtime, feature-gated builtins), hooks and the host embedding
- [Data Flows](./praxis-policy-dataflow.mmd) - Sequence diagram of a policy-enforced MCP tool call and CIBA out-of-band approval
- [Dependencies](./praxis-policy-dependencies.mmd) - Required and feature-gated crates, plus platform and external service dependencies

### For Architects
- [C4 Context](./praxis-policy-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./praxis-policy-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./praxis-policy-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./praxis-policy-security-network.txt) - Precise text format for SAR submissions, including secrets, auth and FIPS notes
- [RBAC Visualization](./praxis-policy-rbac.mmd) - TokenReview/SubjectAccessReview `create` permissions the host must grant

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/praxis-policy.md
```
