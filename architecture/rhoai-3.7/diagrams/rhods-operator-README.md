# Architecture Diagrams for rhods-operator

Generated from: `architecture/rhoai-3.7/rhods-operator.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `rhods-operator-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: The diagrams cover the RHOAI 3.7 platform operator (`rhods-operator`, commit `4da7405`, 3.7.0-ea.1). They include the manager's reconcilers (DSCI, DSC, Platform/PlatformModule module orchestration, Kueue, Gateway, Auth, Monitoring), its admission and conversion webhooks, and the platform ingress stack it deploys: `data-science-gateway`, kube-auth-proxy, EnvoyFilter/DestinationRule and the dashboard-redirect nginx. Network diagrams show the default OpenShift OcpRoute mode; XKS differences (LoadBalancer, `rh-ai-gateway` namespace, cert-manager, `cloudmanager`) are noted but not drawn as separate paths. Module operators and their component CRs are external to this repository and appear only as deployment targets. Bundled Argo/DSP CRDs and roles from the embedded payload are excluded, as in the source document.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./rhods-operator-component.mmd) - Reconcilers, webhooks, operator APIs, module operators and the ingress stack the operator creates
- [Data Flows](./rhods-operator-dataflow.mmd) - Sequence diagram: platform install and module reconciliation, user request through the Gateway (OAuth login), legacy URL redirect, monitor label injection
- [Dependencies](./rhods-operator-dependencies.mmd) - Go libraries, cluster services and internal RHOAI dependencies

### For Architects
- [C4 Context](./rhods-operator-c4-context.dsl) - System context and containers (Structurizr DSL)
- [Component Overview](./rhods-operator-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./rhods-operator-security-network.mmd) - Trust zones, ports, TLS modes and auth for the Gateway, kube-auth-proxy, redirects and operator endpoints
- [Security Network Diagram (ASCII)](./rhods-operator-security-network.txt) - Precise text format for SAR submissions, with services, RBAC, webhooks, gateway config, secrets and FIPS notes
- [RBAC Visualization](./rhods-operator-rbac.mmd) - Operator ClusterRole (high-privilege rules highlighted), kube-auth-proxy binding and Auth CR-driven group roles

## Security Highlights

- `rhods-operator-role` grants `bind`/`escalate` on (cluster)roles and full CRUD on CRDs, webhook configurations, SCCs, Secrets and Namespaces. The operator SA is effectively a cluster-admin-equivalent credential.
- The `servicemonitor-injector` and `podmonitor-injector` webhooks have no selectors and use `failurePolicy: Fail`, so they affect every namespace.
- DestinationRule `data-science-tls-rule` sets `insecureSkipVerify: true` for Envoy → kube-auth-proxy and Envoy → backends.
- The legacy redirect hop from the router to nginx is plaintext HTTP on 8080/TCP.
- `cloudmanager` is built with an undeclared `CGO_ENABLED` ARG and without `GOEXPERIMENT=strictfipsruntime`. The CSV declares `fips-compliant: "false"`.

## How to Use

### Mermaid Source Files (.mmd files)
- **In GitHub/GitLab**: Paste into markdown with ````mermaid` code blocks - renders automatically!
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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/rhods-operator.md
```
