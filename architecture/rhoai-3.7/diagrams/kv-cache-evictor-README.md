# Architecture Diagrams for kv-cache-evictor

Generated from: `architecture/rhoai-3.7/kv-cache-evictor.md`
Date: 2026-12-10

**Note**: Diagram filenames use the base component name without a version, because the directory is already versioned. This index is named `kv-cache-evictor-README.md` because `README.md` in this directory indexes the platform diagrams.

**Scope note**: kv-cache-evictor (image `odh-llm-d-kv-pvc-evictor-rhel9`, binary `pvc-evictor`) is a single-process Go service. It runs as a standalone Deployment or as a sidecar in a vLLM Pod. It has no CRDs, RBAC, Kubernetes API access, HTTP endpoints or egress. Its only network surface is an optional, unauthenticated ZMQ PUB socket (example port 5570/TCP) for `BlockRemoved` events. The llm-d KV-cache indexer is shown as the subscriber, but that is inferred: this repository does not configure it.

## Available Diagrams

Mermaid diagrams are available as `.mmd` source files. Use GitHub/GitLab's built-in Mermaid rendering, or https://mermaid.live to view and edit.

### For Developers
- [Component Structure](./kv-cache-evictor-component.mmd) - Activator, crawlers, queue, deleter, cleaner and publisher, plus the cache volume
- [Data Flows](./kv-cache-evictor-dataflow.mmd) - Sequence diagram of threshold-driven eviction and optional storage-event publishing
- [Dependencies](./kv-cache-evictor-dependencies.mmd) - Go library, runtime and platform dependency graph

### For Architects
- [C4 Context](./kv-cache-evictor-c4-context.dsl) - System context and containers in C4 format (Structurizr)
- [Component Overview](./kv-cache-evictor-component.mmd) - High-level component view

### For Security Teams
- [Security Network Diagram (Mermaid)](./kv-cache-evictor-security-network.mmd) - Visual network topology (editable)
- [Security Network Diagram (ASCII)](./kv-cache-evictor-security-network.txt) - Precise text format for SAR submissions
- [RBAC Visualization](./kv-cache-evictor-rbac.mmd) - Shows there is no Kubernetes RBAC, and the POSIX filesystem access the evictor needs instead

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
/generate-architecture-diagrams --architecture=architecture/rhoai-3.7/kv-cache-evictor.md
```
