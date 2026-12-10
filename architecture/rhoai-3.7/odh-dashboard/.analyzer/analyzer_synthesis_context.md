# Analyzer Synthesis Context: odh-dashboard

This file is a bounded, source-linked projection. Read it before the full analyzer JSON. It does not replace the authoritative JSON.

## Coverage Findings

- **crds (observed)**: 3 crds facts extracted [source: dashboard-operator/config/crd/bases/components.platform.opendatahub.io_dashboards.yaml:2, packages/notebooks/upstream/workspaces/controller/api/v1beta1/workspace_types.go:388, packages/notebooks/upstream/workspaces/controller/api/v1beta1/workspacekind_types.go:954]
- **grpc_services (not-verified)**: 0 grpc_services facts extracted; absence is not proven by the available coverage
- **http_endpoints (observed)**: 37 http_endpoints facts extracted [source: backend/src/app.ts:4, backend/src/routes/module-federation.ts:1, backend/src/routes/root.ts:1, backend/src/routes/wss/k8s/index.ts:78, dashboard-operator/cmd/manager/main.go:172, dashboard-operator/cmd/manager/main.go:176, distributions/core-bff/bff/internal/api/routes.go:1, distributions/core-bff/bff/internal/api/routes.go:106, packages/agent-ops/bff/internal/api/app.go:271, packages/agent-ops/bff/internal/api/app.go:305, packages/ai-safety/bff/internal/api/app.go:197, packages/ai-safety/bff/internal/api/app.go:222, packages/automl/bff/internal/api/app.go:380, packages/automl/bff/internal/api/app.go:406, packages/autorag/bff/internal/api/app.go:567, packages/autorag/bff/internal/api/app.go:593, packages/data-connect-hub/bff/internal/api/app.go:245, packages/data-connect-hub/bff/internal/api/app.go:276, packages/data-connect-hub/bff/internal/api/connection_create_handler.go:93, packages/data-connect-hub/bff/internal/api/connection_types_handler.go:114, packages/data-connect-hub/bff/internal/api/connections_handler.go:83, packages/data-connect-hub/bff/internal/api/test_credentials_handler.go:80, packages/data-registry/bff/internal/api/app.go:304, packages/data-registry/bff/internal/api/app.go:329, packages/eval-hub/bff/internal/api/app.go:290, packages/eval-hub/bff/internal/api/app.go:327, packages/gen-ai/bff/internal/api/app.go:633, packages/gen-ai/bff/internal/api/app.go:679, packages/maas/bff/internal/api/app.go:320, packages/maas/bff/internal/api/app.go:348, packages/mlflow/bff/internal/api/app.go:334, packages/mlflow/bff/internal/api/app.go:362, packages/model-registry/upstream/bff/internal/api/app.go:563, packages/model-registry/upstream/bff/internal/api/app.go:587, packages/notebooks/upstream/workspaces/backend/api/app.go:152, packages/notebooks/upstream/workspaces/controller/cmd/main.go:314, packages/notebooks/upstream/workspaces/controller/cmd/main.go:318]
- **services (observed)**: 2 services facts extracted [source: dashboard-operator/config/certmanager/metrics.yaml:1, dashboard-operator/internal/controller/resources/dashboard-redirect-service.tmpl.yaml:1]
- **ingress (observed)**: 1 ingress facts extracted [source: dashboard-operator/internal/controller/resources/dashboard-redirect-legacy-gateway-route.tmpl.yaml:1]
- **webhooks (observed)**: 2 webhooks facts extracted [source: dashboard-operator/config/webhook/webhook.yaml:1, packages/notebooks/upstream/workspaces/controller/manifests/kustomize/base/crd/workspacekinds_webhook_patch.yaml:3, packages/notebooks/upstream/workspaces/controller/manifests/kustomize/base/crd/workspaces_webhook_patch.yaml:3]

## Deterministic Cross-References

- **network**: HTTP ALL /_mf/:name/* —served-by→ odh-dashboard-operator-metrics-service; endpoint and service share an explicit owner or port [source: backend/src/routes/module-federation.ts:1, dashboard-operator/config/certmanager/metrics.yaml:1]
- **network**: HTTP ALL /api/* —served-by→ odh-dashboard-operator-metrics-service; endpoint and service share an explicit owner or port [source: backend/src/app.ts:4, dashboard-operator/config/certmanager/metrics.yaml:1]
- **network**: HTTP GET / —served-by→ odh-dashboard-operator-metrics-service; endpoint and service share an explicit owner or port [source: backend/src/routes/root.ts:1, dashboard-operator/config/certmanager/metrics.yaml:1]
- **network**: HTTP GET /healthcheck —served-by→ {registry-name}; endpoint and service share an explicit owner or port [source: dashboard-operator/internal/controller/resources/dashboard-redirect-service.tmpl.yaml:1, distributions/core-bff/bff/internal/api/routes.go:1]
- **network**: HTTP WS /wss/k8s/* —served-by→ odh-dashboard-operator-metrics-service; endpoint and service share an explicit owner or port [source: backend/src/routes/wss/k8s/index.ts:78, dashboard-operator/config/certmanager/metrics.yaml:1]
- **security**: ALL /api/* —protected-by→ Bearer Token (Authorization header) or internal ServiceAccount token; Go BFF authentication configuration: auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: backend/src/app.ts:4, packages/agent-ops/bff/cmd/main.go:42]

## Behavioral Evidence

- **conditional-metrics-enforcement (unresolved)** controller-runtime metrics: controller-runtime metrics serving surface; limitations=The controller-runtime manager Metrics binding does not use one direct lexical options object with a stable SecureServing condition [source: packages/notebooks/upstream/workspaces/backend/internal/helper/k8s.go:76-78]
- **conditional-metrics-enforcement (unresolved)** controller-runtime metrics: controller-runtime metrics serving surface; limitations=The controller-runtime manager Metrics binding does not use one direct lexical options object with a stable SecureServing condition [source: packages/notebooks/upstream/workspaces/controller/cmd/main.go:207-213]
- **named-watch-predicate (unresolved)** internal/controller.SetupWithManager: /v1/Namespace; literal names=; limitations=Watch predicates use a dynamic value or unsupported wrapper; named-resource filtering is unresolved [source: dashboard-operator/internal/controller/controller_setup.go:58-58]
- **named-watch-predicate (unresolved)** internal/controller.SetupWithManager: /v1/Namespace; literal names=; limitations=Watch predicates use a dynamic value or unsupported wrapper; named-resource filtering is unresolved [source: dashboard-operator/internal/controller/controller_setup.go:59-59]

## Gap Evidence Index

### authentication

- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `dashboard-operator/cmd/manager/main.go`:172 (:8081/healthz, None)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `dashboard-operator/cmd/manager/main.go`:176 (:8081/readyz, None)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `distributions/core-bff/bff/internal/api/app.go`:239 (Kubernetes API, ServiceAccount token (in-cluster))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/agent-ops/bff/cmd/main.go`:42 (/api/*, Bearer Token (Authorization header) or internal ServiceAccount token)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/ai-safety/bff/cmd/main.go`:42 (/api/*, Bearer Token (Authorization header) or internal ServiceAccount token)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/autorag/bff/internal/integrations/kubernetes/router_ca.go`:24 (Kubernetes API, ServiceAccount token (in-cluster))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/data-connect-hub/bff/cmd/main.go`:43 (/api/*, Bearer Token (Authorization header) or internal ServiceAccount token)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/eval-hub/bff/cmd/main.go`:44 (/api/*, Bearer Token (Authorization header) or internal ServiceAccount token)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/maas/bff/cmd/main.go`:41 (/api/*, Bearer Token (Authorization header) or internal ServiceAccount token)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `packages/model-registry/upstream/bff/cmd/main.go`:60 (/api/v1/*, Bearer Token (Authorization header) or internal ServiceAccount token)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Under which configuration branch does the metrics serving surface install authentication and authorization?
  **Expected signal:** a direct SecureServing condition and controller-runtime authn/authz FilterProvider assignment
  **Candidate:** `packages/notebooks/upstream/workspaces/backend/internal/helper/k8s.go`:76-78 (controller-runtime metrics, controller-runtime metrics serving surface)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Under which configuration branch does the metrics serving surface install authentication and authorization?
  **Expected signal:** a direct SecureServing condition and controller-runtime authn/authz FilterProvider assignment
  **Candidate:** `packages/notebooks/upstream/workspaces/controller/cmd/main.go`:207-213 (controller-runtime metrics, controller-runtime metrics serving surface)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### authorization

- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (dashboard-operator-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (odh-dashboard-operator-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which workload identity receives this role and where is it used?
  **Expected signal:** service account or subject-to-workload binding
  **Candidate:** `dashboard-operator/config/rbac/role_binding.yaml`:1 (dashboard-operator-role, dashboard-operator-rolebinding)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which workload identity receives this role and where is it used?
  **Expected signal:** service account or subject-to-workload binding
  **Candidate:** `dashboard-operator/config/rbac/role_binding.yaml`:1 (odh-dashboard-operator-role, odh-dashboard-operator-rolebinding)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### configuration_lifecycle

- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile`:71 (Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux`:68 (Dockerfile.konflux:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.agent-ops`:110 (Dockerfile.konflux.agent-ops:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.ai-safety`:102 (Dockerfile.konflux.ai-safety:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.automl`:116 (Dockerfile.konflux.automl:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.autorag`:116 (Dockerfile.konflux.autorag:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.core-bff`:126 (Dockerfile.konflux.core-bff:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.dashboard-operator`:35 (Dockerfile.konflux.dashboard-operator:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.data-connect-hub`:101 (Dockerfile.konflux.data-connect-hub:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.data-registry`:113 (Dockerfile.konflux.data-registry:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.eval-hub`:109 (Dockerfile.konflux.eval-hub:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfile.konflux.genai`:109 (Dockerfile.konflux.genai:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### egress

- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `distributions/core-bff/bff/internal/api/app.go`:239 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `distributions/core-bff/bff/internal/api/cluster_info.go`:263 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `distributions/core-bff/bff/internal/integrations/kubernetes/shared_k8s_client.go`:45 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/agent-ops/bff/internal/integrations/kubernetes/internal_k8s_client.go`:64 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/agent-ops/bff/internal/integrations/kubernetes/token_k8s_client.go`:106 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/autox-core/services/kubernetes/client_internal.go`:63 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/autox-core/services/kubernetes/client_token.go`:51 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/data-connect-hub/bff/internal/integrations/kubernetes/data_connect_hub_gateway.go`:30 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/data-connect-hub/bff/internal/integrations/kubernetes/token_k8s_client.go`:203 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/data-registry/bff/internal/integrations/kubernetes/token_k8s_client.go`:84 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/eval-hub/bff/internal/api/inferenceservices_handler.go`:94 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `packages/eval-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go`:295 (Kubernetes API, client-go dynamic client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### http_endpoints

- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `distributions/core-bff/bff/internal/api/routes.go`:106 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/agent-ops/bff/internal/api/app.go`:271 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/agent-ops/bff/internal/api/app.go`:305 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/ai-safety/bff/internal/api/app.go`:197 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/ai-safety/bff/internal/api/app.go`:222 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/automl/bff/internal/api/app.go`:380 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/autorag/bff/internal/api/app.go`:567 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/autorag/bff/internal/api/app.go`:593 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/data-connect-hub/bff/internal/api/app.go`:245 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/gen-ai/bff/internal/api/app.go`:679 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/maas/bff/internal/api/app.go`:348 (/, Unknown, internal/api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `packages/notebooks/upstream/workspaces/backend/api/app.go`:152 (/, Unknown, api)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### integration_points

- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (API client, Kubernetes API)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (AcceleratorProfile CR, CRD CRUD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, HardwareProfile CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, Kubeflow Notebooks)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, ModelRegistry CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, DSCInitialization CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, DataScienceCluster CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, Feast FeatureStore CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, KServe InferenceService)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, MLflow CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, TrustyAI CRs)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (Gateway API, HTTPRoute CRUD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### internal_dependencies

- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, Gateway API)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, HardwareProfile CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, Kubeflow Notebooks (kubeflow.org))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD CRUD, ModelRegistry (modelregistry.opendatahub.io))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, DSCInitialization CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, DataScienceCluster CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, Feast (feast.dev))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, KServe InferenceService)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, MLflow (mlflow.opendatahub.io))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (CRD Watch, TrustyAI (trustyai.opendatahub.io))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (Kubernetes API (nodes), list)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `dashboard-operator/config/rbac/role.yaml`:1 (Kubernetes API (persistent volumes), list)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### kubernetes_relationships

- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:46 (api/v1alpha1/Dashboard)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:47 (apps/v1/Deployment)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:48 (/v1/Service)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:51 (/v1/ServiceAccount)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:52 (networking.k8s.io/v1/NetworkPolicy)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:53 (rbac.authorization.k8s.io/v1/ClusterRole)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:54 (rbac.authorization.k8s.io/v1/ClusterRoleBinding)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:55 (rbac.authorization.k8s.io/v1/Role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:56 (rbac.authorization.k8s.io/v1/RoleBinding)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:57 (policy/v1/PodDisruptionBudget)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which literal resource names constrain this controller watch, and where are matching events routed?
  **Expected signal:** a supported literal named-resource predicate and any explicit event-handler target
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:58-58 (/v1/Namespace, internal/controller.SetupWithManager)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which literal resource names constrain this controller watch, and where are matching events routed?
  **Expected signal:** a supported literal named-resource predicate and any explicit event-handler target
  **Candidate:** `dashboard-operator/internal/controller/controller_setup.go`:59-59 (/v1/Namespace, internal/controller.SetupWithManager)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### services

- **Question:** Which workload owns this Service and does its target port match a runtime listener?
  **Expected signal:** selector, target deployment, port mapping, or listener
  **Candidate:** `dashboard-operator/config/certmanager/metrics.yaml`:1 (odh-dashboard-operator, odh-dashboard-operator-metrics-service)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which container listener, probe, and service mapping expose this workload?
  **Expected signal:** container port, probe, service account, or lifecycle configuration
  **Candidate:** `dashboard-operator/config/manager/manager.yaml`:1 (odh-dashboard-operator)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which container listener, probe, and service mapping expose this workload?
  **Expected signal:** container port, probe, service account, or lifecycle configuration
  **Candidate:** `dashboard-operator/internal/controller/resources/dashboard-redirect-deployment.tmpl.yaml`:1 ({registry-name})
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which workload owns this Service and does its target port match a runtime listener?
  **Expected signal:** selector, target deployment, port mapping, or listener
  **Candidate:** `dashboard-operator/internal/controller/resources/dashboard-redirect-service.tmpl.yaml`:1 ({registry-name})
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### webhooks

- **Question:** Which handler implements this webhook and what admission/resource semantics does it enforce?
  **Expected signal:** handler registration, rules, failure policy, or service binding
  **Candidate:** `dashboard-operator/config/webhook/webhook.yaml`:1 (/validate-dashboard, validate.dashboards.components.platform.opendatahub.io)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which handler implements this webhook and what admission/resource semantics does it enforce?
  **Expected signal:** handler registration, rules, failure policy, or service binding
  **Candidate:** `packages/notebooks/upstream/workspaces/controller/manifests/kustomize/base/crd/workspacekinds_webhook_patch.yaml`:3 (/convert, workspacekinds.kubeflow.org)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which handler implements this webhook and what admission/resource semantics does it enforce?
  **Expected signal:** handler registration, rules, failure policy, or service binding
  **Candidate:** `packages/notebooks/upstream/workspaces/controller/manifests/kustomize/base/crd/workspaces_webhook_patch.yaml`:3 (/convert, workspacekinds.kubeflow.org)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship

## Section Evidence

### authentication

- /agent-ops/api/v1/agents/* methods=GET mechanism=Bearer Token + SubjectAccessReview enforcement=Go BFF middleware (RequireAccessToAgent) policy=Per-agent RBAC via SSAR [source: packages/agent-ops/bff/internal/api/middleware.go:1]
- /api/* (backend) methods=ALL mechanism=Bearer Token (x-forwarded-access-token) enforcement=Node.js backend middleware policy=Route-specific user or admin authorization [source: backend/src/utils/constants.ts:32]
- /api/* methods=ALL mechanism=Bearer Token (Authorization header) or internal ServiceAccount token enforcement=Go BFF authentication configuration policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/maas/bff/cmd/main.go:41]
- /api/* methods=ALL mechanism=Bearer Token (Authorization header) or internal ServiceAccount token enforcement=Go BFF authentication configuration policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/agent-ops/bff/cmd/main.go:42]
- /api/* methods=ALL mechanism=Bearer Token (Authorization header) or internal ServiceAccount token enforcement=Go BFF authentication configuration policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/ai-safety/bff/cmd/main.go:42]
- /api/* methods=ALL mechanism=Bearer Token (Authorization header) or internal ServiceAccount token enforcement=Go BFF authentication configuration policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/data-connect-hub/bff/cmd/main.go:43]
- /api/* methods=ALL mechanism=Bearer Token (Authorization header) or internal ServiceAccount token enforcement=Go BFF authentication configuration policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/eval-hub/bff/cmd/main.go:44]
- /api/k8s/* methods=ALL mechanism=Bearer Token to K8s Impersonation enforcement=Node.js proxy to K8s API policy=User Kubernetes RBAC [source: backend/src/utils/proxy.ts:33]
- /api/v1/* methods=ALL mechanism=Bearer Token (Authorization header) or internal ServiceAccount token enforcement=Go BFF authentication configuration policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/model-registry/upstream/bff/cmd/main.go:60]
- /gen-ai/api/v1/* methods=ALL mechanism=Bearer Token (x-forwarded-access-token) enforcement=Go BFF middleware (RequireAccessToService) policy=RBAC and namespace access [source: packages/gen-ai/bff/internal/api/middleware.go:169]
- /maas/api/v1/* methods=ALL mechanism=Bearer Token (x-forwarded-access-token or internal) enforcement=Go BFF middleware policy=Internal service account or user token [source: packages/maas/bff/internal/config/environment.go:21]
- :8081/healthz methods=GET mechanism=None enforcement=N/A policy=Kubernetes health probe; unauthenticated by design [source: dashboard-operator/cmd/manager/main.go:172]
- :8081/readyz methods=GET mechanism=None enforcement=N/A policy=Kubernetes readiness probe; unauthenticated by design [source: dashboard-operator/cmd/manager/main.go:176]
- Kubernetes API methods=REST mechanism=ServiceAccount token (in-cluster) enforcement=kube-apiserver policy=In-cluster configuration provides automatic ServiceAccount token authentication [source: packages/autorag/bff/internal/integrations/kubernetes/router_ca.go:24]
- Kubernetes API methods=REST mechanism=ServiceAccount token (in-cluster) enforcement=kube-apiserver policy=RBAC enforced via odh-dashboard-operator-role ClusterRole; SA odh-dashboard-operator [source: distributions/core-bff/bff/internal/api/app.go:239]
- Operator webhook methods=CREATE mechanism=Kubernetes admission enforcement=ValidatingWebhookConfiguration policy=Admission validation [source: dashboard-operator/config/webhook/webhook.yaml:1]
### http_endpoints

- ALL /_mf/:name/* on port 8443; transport= encryption=TLS (kube-rbac-proxy) auth=user_token owner= [source: backend/src/routes/module-federation.ts:1]
- ALL /api/* on port 8443; transport= encryption=TLS (kube-rbac-proxy) auth=OpenShift project list + user_token owner= [source: backend/src/app.ts:4]
- GET / on port 8443; transport= encryption=TLS (kube-rbac-proxy) auth=OpenShift project list owner= [source: backend/src/routes/root.ts:1]
- GET /api/v1alpha1/data/connection-types on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-connect-hub/bff/internal/api/connection_types_handler.go:114]
- GET /api/v1alpha1/data/connections on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-connect-hub/bff/internal/api/connections_handler.go:83]
- GET /healthcheck on port 8080; transport= encryption=None auth=None owner= [source: distributions/core-bff/bff/internal/api/routes.go:1]
- GET /healthz on port ; transport=HTTP/1.1 encryption= auth= owner=cmd [source: packages/notebooks/upstream/workspaces/controller/cmd/main.go:314]
- GET /healthz on port ; transport=HTTP/1.1 encryption= auth= owner=cmd/manager [source: dashboard-operator/cmd/manager/main.go:172]
- GET /readyz on port ; transport=HTTP/1.1 encryption= auth= owner=cmd [source: packages/notebooks/upstream/workspaces/controller/cmd/main.go:318]
- GET /readyz on port ; transport=HTTP/1.1 encryption= auth= owner=cmd/manager [source: dashboard-operator/cmd/manager/main.go:176]
- POST /api/v1alpha1/data/connections on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-connect-hub/bff/internal/api/connection_create_handler.go:93]
- POST /api/v1alpha1/data/test/credentials on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-connect-hub/bff/internal/api/test_credentials_handler.go:80]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=api [source: packages/notebooks/upstream/workspaces/backend/api/app.go:152]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/autorag/bff/internal/api/app.go:567]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/model-registry/upstream/bff/internal/api/app.go:587]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-registry/bff/internal/api/app.go:304]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/automl/bff/internal/api/app.go:406]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/mlflow/bff/internal/api/app.go:362]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-registry/bff/internal/api/app.go:329]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/eval-hub/bff/internal/api/app.go:290]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/eval-hub/bff/internal/api/app.go:327]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/gen-ai/bff/internal/api/app.go:633]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/mlflow/bff/internal/api/app.go:334]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/maas/bff/internal/api/app.go:320]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/model-registry/upstream/bff/internal/api/app.go:563]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-connect-hub/bff/internal/api/app.go:276]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/data-connect-hub/bff/internal/api/app.go:245]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/autorag/bff/internal/api/app.go:593]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/maas/bff/internal/api/app.go:348]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/automl/bff/internal/api/app.go:380]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/ai-safety/bff/internal/api/app.go:222]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/ai-safety/bff/internal/api/app.go:197]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/agent-ops/bff/internal/api/app.go:305]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/agent-ops/bff/internal/api/app.go:271]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: distributions/core-bff/bff/internal/api/routes.go:106]
- Unknown / on port ; transport=HTTP/1.1 encryption= auth= owner=internal/api [source: packages/gen-ai/bff/internal/api/app.go:679]
- WS /wss/k8s/* on port 8443; transport= encryption=TLS (kube-rbac-proxy) auth=user_token owner= [source: backend/src/routes/wss/k8s/index.ts:78]
### integrations

- AcceleratorProfile CR interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Manage hardware accelerator profiles [source: dashboard-operator/config/rbac/role.yaml:1]
- DSCInitialization CR interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read platform initialization state [source: dashboard-operator/config/rbac/role.yaml:1]
- DataScienceCluster CR interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read enabled platform components [source: dashboard-operator/config/rbac/role.yaml:1]
- Feast FeatureStore CR interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read feature store instances [source: dashboard-operator/config/rbac/role.yaml:1]
- Gateway API interaction=HTTPRoute CRUD role=runtime-transport protocol=HTTPS purpose=Manage Gateway API routing resources [source: dashboard-operator/config/rbac/role.yaml:1]
- HardwareProfile CR interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Manage hardware profile resources [source: dashboard-operator/config/rbac/role.yaml:1]
- KServe InferenceService interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read model serving state [source: dashboard-operator/config/rbac/role.yaml:1]
- Kubeflow Notebooks interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Create and manage notebook workbenches [source: dashboard-operator/config/rbac/role.yaml:1]
- Kubernetes API interaction=API client role=runtime-integration protocol=HTTPS purpose=Cluster resource management via RBAC [source: dashboard-operator/config/rbac/role.yaml:1]
- MCP Servers interaction=SSE/Streamable HTTP role=runtime-transport protocol=SSE/streamable HTTP purpose=Tool discovery and invocation [source: packages/gen-ai/bff/internal/constants/mcp.go:11]
- MLflow CR interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read MLflow instances [source: dashboard-operator/config/rbac/role.yaml:1]
- ModelRegistry CR interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Manage model registry instances [source: dashboard-operator/config/rbac/role.yaml:1]
- NIM Account CR interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Manage NVIDIA NIM account configuration [source: dashboard-operator/config/rbac/role.yaml:1]
- OLM (operators.coreos.com) interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Operator subscription status [source: dashboard-operator/config/rbac/role.yaml:1]
- OpenShift Console interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Console link resources [source: dashboard-operator/config/rbac/role.yaml:1]
- OpenShift Image Streams interaction=REST role=runtime-transport protocol=HTTPS purpose=Image stream access [source: dashboard-operator/config/rbac/role.yaml:1]
- OpenShift Routes interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Dashboard route status [source: dashboard-operator/config/rbac/role.yaml:1]
- OpenShift Users/Groups interaction=REST role=runtime-transport protocol=HTTPS purpose=User and group management [source: dashboard-operator/config/rbac/role.yaml:1]
- ServingRuntime CR interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Manage serving runtime templates [source: dashboard-operator/config/rbac/role.yaml:1]
- TrustyAI CRs interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read TrustyAI service resources [source: dashboard-operator/config/rbac/role.yaml:1]
- rhods-operator / opendatahub-operator interaction=CRD Watch (Dashboard CR) role=runtime-integration protocol=HTTPS purpose=Operator creates Dashboard CR; dashboard-operator reconciles it [source: dashboard-operator/charts/dashboard/values.yaml:18]
### internal_dependencies

- DSCInitialization CR interaction=CRD Watch role=runtime-integration purpose=Read platform initialization state [source: dashboard-operator/config/rbac/role.yaml:1]
- DataScienceCluster CR interaction=CRD Watch role=runtime-integration purpose=Read enabled platform components [source: dashboard-operator/config/rbac/role.yaml:1]
- Feast (feast.dev) interaction=CRD Watch role=runtime-integration purpose=Read feature store instances [source: dashboard-operator/config/rbac/role.yaml:1]
- Gateway API interaction=CRD CRUD role=unknown purpose=Manage Gateway API routing resources [source: dashboard-operator/config/rbac/role.yaml:1]
- HardwareProfile CR interaction=CRD CRUD role=unknown purpose=Manage hardware profile resources [source: dashboard-operator/config/rbac/role.yaml:1]
- KServe InferenceService interaction=CRD Watch role=runtime-integration purpose=Read model serving state [source: dashboard-operator/config/rbac/role.yaml:1]
- KServe InferenceService interaction=CRD Watch role=runtime-integration purpose=Read model serving state [source: packages/eval-hub/bff/internal/api/inferenceservices_handler.go:101]
- Kubeflow Notebooks (kubeflow.org) interaction=CRD CRUD role=unknown purpose=Create and manage notebook workbenches [source: dashboard-operator/config/rbac/role.yaml:1]
- Kubernetes API (nodes) interaction=list role=unknown purpose=nodes resource access via RBAC [source: dashboard-operator/config/rbac/role.yaml:1]
- Kubernetes API (persistent volumes) interaction=list role=unknown purpose=persistentvolumes resource access via RBAC [source: dashboard-operator/config/rbac/role.yaml:1]
- MLflow (mlflow.opendatahub.io) interaction=CRD Watch role=runtime-integration purpose=Read MLflow instances [source: dashboard-operator/config/rbac/role.yaml:1]
- MLflow (mlflow.opendatahub.io) interaction=CRD Watch role=runtime-integration purpose=Read MLflow instances [source: packages/gen-ai/bff/internal/integrations/mlflow/mlflow_cr.go:41]
- ModelRegistry (modelregistry.opendatahub.io) interaction=CRD CRUD role=unknown purpose=Manage model registry instances [source: dashboard-operator/config/rbac/role.yaml:1]
- ModelRegistry (modelregistry.opendatahub.io) interaction=CRD CRUD role=unknown purpose=Manage model registry instances [source: packages/model-registry/upstream/bff/internal/redhat/repositories/model_registry_settings_repository.go:110]
- OpenShift Cluster Configuration interaction=APIServer resource read role=runtime-integration purpose=Read cluster-wide API server configuration [source: dashboard-operator/internal/tls/resolve.go:178]
- TrustyAI (trustyai.opendatahub.io) interaction=CRD Watch role=runtime-integration purpose=Read TrustyAI service resources [source: dashboard-operator/config/rbac/role.yaml:1]
- mlflow-go interaction=Go library role=runtime-library purpose=Use runtime packages from github.com/opendatahub-io/mlflow-go [source: packages/gen-ai/bff/internal/integrations/mlflow/client.go:6]
- odh-platform-utilities interaction=Go Library role=runtime-library purpose=Platform detection, manifest rendering, and deployment helpers [source: dashboard-operator/go.mod]
- odh-platform-utilities interaction=Go library role=runtime-library purpose=Use runtime packages from github.com/opendatahub-io/odh-platform-utilities [source: dashboard-operator/api/v1alpha1/dashboard_types.go:4]
- rhods-operator / opendatahub-operator interaction=CRD Watch role=runtime-integration purpose=Creates and owns the Dashboard custom resource [source: dashboard-operator/charts/dashboard/values.yaml:18]
### services

- odh-dashboard-operator-metrics-service port=8443 target=8443 protocol=TCP encryption= auth= [source: dashboard-operator/config/certmanager/metrics.yaml:1]
- {registry-name} port=8080 target=8080 protocol=TCP encryption= auth= [source: dashboard-operator/internal/controller/resources/dashboard-redirect-service.tmpl.yaml:1]

## Cross-Cutting Evidence

### deployment_topology

- **observed**: Controller-created Deployment workload {registry-name} uses service account  and 1 container(s) [source: dashboard-operator/internal/controller/resources/dashboard-redirect-deployment.tmpl.yaml:1]
- **observed**: Deployment workload odh-dashboard-operator uses service account odh-dashboard-operator and 1 container(s) [source: dashboard-operator/config/manager/manager.yaml:1]
- **observed**: Service odh-dashboard-operator-metrics-service targets odh-dashboard-operator with 1 port(s) [source: dashboard-operator/config/certmanager/metrics.yaml:1]
- **observed**: Service {registry-name} targets {registry-name} with 1 port(s) [source: dashboard-operator/internal/controller/resources/dashboard-redirect-service.tmpl.yaml:1]
### disconnected_deployment

- **unresolved**: No complete deterministic evidence family was extracted; targeted source/configuration review may be required [source: coverage:disconnected_deployment]
### high_availability

- **unresolved**: No complete deterministic evidence family was extracted; targeted source/configuration review may be required [source: coverage:high_availability]
### ingress

- **observed**: HTTP GET /api/v1alpha1/data/connection-types is owned by internal/api [source: packages/data-connect-hub/bff/internal/api/connection_types_handler.go:114]
- **observed**: HTTP GET /api/v1alpha1/data/connections is owned by internal/api [source: packages/data-connect-hub/bff/internal/api/connections_handler.go:83]
- **observed**: HTTP GET /healthz is owned by cmd [source: packages/notebooks/upstream/workspaces/controller/cmd/main.go:314]
- **observed**: HTTP GET /healthz is owned by cmd/manager [source: dashboard-operator/cmd/manager/main.go:172]
- **observed**: HTTP GET /readyz is owned by cmd [source: packages/notebooks/upstream/workspaces/controller/cmd/main.go:318]
- **observed**: HTTP GET /readyz is owned by cmd/manager [source: dashboard-operator/cmd/manager/main.go:176]
- **observed**: HTTP POST /api/v1alpha1/data/connections is owned by internal/api [source: packages/data-connect-hub/bff/internal/api/connection_create_handler.go:93]
- **observed**: HTTP POST /api/v1alpha1/data/test/credentials is owned by internal/api [source: packages/data-connect-hub/bff/internal/api/test_credentials_handler.go:80]
- **observed**: HTTP Unknown / is owned by api [source: packages/notebooks/upstream/workspaces/backend/api/app.go:152]
- **observed**: HTTP Unknown / is owned by internal/api [source: packages/maas/bff/internal/api/app.go:348]
- **observed**: Route {template-value} serves host {template-value} via TLS; backend={registry-name}; transport=HTTPS [source: dashboard-operator/internal/controller/resources/dashboard-redirect-legacy-gateway-route.tmpl.yaml:1]
### security

- **observed**: ALL /api/* (backend) uses Bearer Token (x-forwarded-access-token) at Node.js backend middleware; policy=Route-specific user or admin authorization [source: backend/src/utils/constants.ts:32]
- **observed**: ALL /api/* uses Bearer Token (Authorization header) or internal ServiceAccount token at Go BFF authentication configuration; policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/agent-ops/bff/cmd/main.go:42]
- **observed**: ALL /api/k8s/* uses Bearer Token to K8s Impersonation at Node.js proxy to K8s API; policy=User Kubernetes RBAC [source: backend/src/utils/proxy.ts:33]
- **observed**: ALL /api/v1/* uses Bearer Token (Authorization header) or internal ServiceAccount token at Go BFF authentication configuration; policy=auth-method flag accepts internal or user_token; token header and Bearer prefix are configurable [source: packages/model-registry/upstream/bff/cmd/main.go:60]
- **observed**: ALL /gen-ai/api/v1/* uses Bearer Token (x-forwarded-access-token) at Go BFF middleware (RequireAccessToService); policy=RBAC and namespace access [source: packages/gen-ai/bff/internal/api/middleware.go:169]
- **observed**: ALL /maas/api/v1/* uses Bearer Token (x-forwarded-access-token or internal) at Go BFF middleware; policy=Internal service account or user token [source: packages/maas/bff/internal/config/environment.go:21]
- **observed**: CREATE Operator webhook uses Kubernetes admission at ValidatingWebhookConfiguration; policy=Admission validation [source: dashboard-operator/config/webhook/webhook.yaml:1]
- **observed**: GET /agent-ops/api/v1/agents/* uses Bearer Token + SubjectAccessReview at Go BFF middleware (RequireAccessToAgent); policy=Per-agent RBAC via SSAR [source: packages/agent-ops/bff/internal/api/middleware.go:1]
- **observed**: GET :8081/healthz uses None at N/A; policy=Kubernetes health probe; unauthenticated by design [source: dashboard-operator/cmd/manager/main.go:172]
- **observed**: GET :8081/readyz uses None at N/A; policy=Kubernetes readiness probe; unauthenticated by design [source: dashboard-operator/cmd/manager/main.go:176]
- **observed**: RBAC role dashboard-operator-role grants 65 rule(s) [source: dashboard-operator/config/rbac/role.yaml:1]
- **observed**: RBAC role odh-dashboard-operator-role grants 65 rule(s) [source: dashboard-operator/config/rbac/role.yaml:1]
- **observed**: REST Kubernetes API uses ServiceAccount token (in-cluster) at kube-apiserver; policy=In-cluster configuration provides automatic ServiceAccount token authentication [source: packages/autorag/bff/internal/integrations/kubernetes/router_ca.go:24]
- **observed**: REST Kubernetes API uses ServiceAccount token (in-cluster) at kube-apiserver; policy=RBAC enforced via odh-dashboard-operator-role ClusterRole; SA odh-dashboard-operator [source: distributions/core-bff/bff/internal/api/app.go:239]
- **literal**: rbac-ref targets SelfSubjectAccessReviews: Token or subject access review call [source: distributions/core-bff/bff/internal/integrations/kubernetes/token_k8s_client.go:152, distributions/core-bff/bff/internal/integrations/kubernetes/token_k8s_client.go:186, distributions/core-bff/bff/internal/integrations/kubernetes/token_k8s_client.go:232, distributions/core-bff/bff/internal/integrations/kubernetes/token_k8s_client.go:318, distributions/core-bff/bff/internal/integrations/kubernetes/token_k8s_client.go:344, distributions/core-bff/bff/internal/integrations/kubernetes/token_k8s_client.go:45, distributions/core-bff/bff/internal/repositories/cluster_settings_authz.go:101, packages/agent-ops/bff/internal/integrations/kubernetes/agent_rbac.go:72, packages/agent-ops/bff/internal/integrations/kubernetes/token_k8s_client.go:129, packages/agent-ops/bff/internal/integrations/kubernetes/token_k8s_client.go:160, packages/agent-ops/bff/internal/integrations/kubernetes/token_k8s_client.go:43, packages/ai-safety/bff/internal/integrations/kubernetes/token_k8s_client.go:117, packages/ai-safety/bff/internal/integrations/kubernetes/token_k8s_client.go:148, packages/ai-safety/bff/internal/integrations/kubernetes/token_k8s_client.go:42, packages/autox-core/services/kubernetes/client_base.go:125, packages/autox-core/services/kubernetes/client_base.go:149, packages/data-connect-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:121, packages/data-connect-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:152, packages/data-connect-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:168, packages/data-connect-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:46, packages/data-registry/bff/internal/integrations/kubernetes/token_k8s_client.go:125, packages/data-registry/bff/internal/integrations/kubernetes/token_k8s_client.go:156, packages/data-registry/bff/internal/integrations/kubernetes/token_k8s_client.go:43, packages/eval-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:121, packages/eval-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:152, packages/eval-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:278, packages/eval-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:307, packages/eval-hub/bff/internal/integrations/kubernetes/token_k8s_client.go:46, packages/gen-ai/bff/internal/integrations/kubernetes/token_k8s_client.go:348, packages/gen-ai/bff/internal/integrations/kubernetes/token_k8s_client.go:551, packages/gen-ai/bff/internal/integrations/kubernetes/token_k8s_client.go:595, packages/gen-ai/bff/internal/integrations/kubernetes/token_k8s_client.go:639, packages/maas/bff/internal/integrations/kubernetes/token_k8s_client.go:117, packages/maas/bff/internal/integrations/kubernetes/token_k8s_client.go:148, packages/maas/bff/internal/integrations/kubernetes/token_k8s_client.go:235, packages/maas/bff/internal/integrations/kubernetes/token_k8s_client.go:45, packages/mlflow/bff/internal/integrations/kubernetes/token_k8s_client.go:177, packages/mlflow/bff/internal/integrations/kubernetes/token_k8s_client.go:43, packages/model-registry/upstream/bff/internal/integrations/kubernetes/token_k8s_client.go:109, packages/model-registry/upstream/bff/internal/integrations/kubernetes/token_k8s_client.go:139, packages/model-registry/upstream/bff/internal/integrations/kubernetes/token_k8s_client.go:220, packages/model-registry/upstream/bff/internal/integrations/kubernetes/token_k8s_client.go:252, packages/model-registry/upstream/bff/internal/integrations/kubernetes/token_k8s_client.go:42]
- **literal**: rbac-ref targets SubjectAccessReviews: Token or subject access review call [source: packages/agent-ops/bff/internal/integrations/kubernetes/agent_rbac.go:40, packages/agent-ops/bff/internal/integrations/kubernetes/internal_k8s_client.go:142, packages/agent-ops/bff/internal/integrations/kubernetes/internal_k8s_client.go:257, packages/ai-safety/bff/internal/integrations/kubernetes/internal_k8s_client.go:119, packages/data-connect-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go:134, packages/data-connect-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go:222, packages/data-connect-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go:23, packages/eval-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go:121, packages/eval-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go:241, packages/eval-hub/bff/internal/integrations/kubernetes/internal_k8s_client.go:273, packages/maas/bff/internal/integrations/kubernetes/internal_k8s_client.go:128, packages/model-registry/upstream/bff/internal/integrations/kubernetes/internal_k8s_client.go:129, packages/model-registry/upstream/bff/internal/integrations/kubernetes/internal_k8s_client.go:169, packages/model-registry/upstream/bff/internal/integrations/kubernetes/internal_k8s_client.go:261, packages/model-registry/upstream/bff/internal/integrations/kubernetes/internal_k8s_client.go:65, packages/model-registry/upstream/bff/internal/integrations/kubernetes/internal_k8s_client.go:97, packages/model-registry/upstream/bff/internal/integrations/kubernetes/namespace_registry_access.go:46]
- **literal**: rbac-ref targets TokenReviews: Token or subject access review call [source: packages/notebooks/upstream/workspaces/backend/cmd/main.go:322]
- **dependency-signal**: rbac-ref targets k8s.io/apiserver/pkg/authorization/authorizer: RBAC/authorization API import [source: packages/notebooks/upstream/workspaces/backend/api/app.go, packages/notebooks/upstream/workspaces/backend/api/auth.go, packages/notebooks/upstream/workspaces/backend/internal/auth/authorization.go]
- **dependency-signal**: rbac-ref targets k8s.io/client-go/kubernetes/typed/authorization/v1: RBAC/authorization API import [source: packages/notebooks/upstream/workspaces/backend/internal/auth/authorization.go]
- **literal**: rbac-ref targets selfSubjectAccessReviewGroup: Token or subject access review call [source: packages/agent-ops/bff/internal/integrations/kubernetes/agent_enrichment_rbac.go:44]
- **literal**: rbac-ref targets subjectAccessReviewGroup: Token or subject access review call [source: packages/agent-ops/bff/internal/integrations/kubernetes/agent_enrichment_rbac.go:28]
- **dependency-signal**: tls-config targets crypto/tls: TLS configuration import [source: dashboard-operator/internal/tls/resolve.go, distributions/core-bff/bff/internal/api/app_proxy.go, distributions/core-bff/bff/internal/api/app_tls.go, distributions/core-bff/bff/internal/api/connection_test_probes.go, distributions/core-bff/bff/internal/config/validate.go, distributions/core-bff/bff/internal/integrations/bffclient/client.go, distributions/core-bff/bff/internal/integrations/httpclient/http.go, distributions/core-bff/bff/internal/proxy/factory.go, distributions/core-bff/bff/internal/proxy/k8s_proxy.go, distributions/core-bff/bff/internal/proxy/ws_handshake.go, distributions/core-bff/bff/internal/proxy/ws_handshake_response.go, distributions/core-bff/bff/internal/proxy/ws_proxy.go, distributions/core-bff/bff/internal/repositories/prometheus.go, packages/agent-ops/bff/internal/integrations/bffclient/client.go, packages/agent-ops/bff/internal/integrations/httpclient/http.go, packages/ai-safety/bff/internal/integrations/bffclient/client.go, packages/ai-safety/bff/internal/integrations/httpclient/http.go, packages/ai-safety/bff/internal/proxy/tls.go, packages/ai-safety/bff/internal/proxy/websocket.go, packages/automl/bff/internal/integrations/modelregistry/client.go, packages/autorag/bff/internal/integrations/maas/gateway_resolver.go, packages/autorag/bff/internal/integrations/maas/maas_client.go, packages/autorag/bff/internal/integrations/maas/root_ca.go, packages/autorag/bff/internal/integrations/vectordb/milvus.go, packages/autorag/bff/internal/integrations/vectordb/neo4j.go, packages/autorag/bff/internal/integrations/vectordb/pgvector.go, packages/autox-core/services/pipelines/client.go, packages/autox-core/services/s3/client.go, packages/data-connect-hub/bff/internal/integrations/bffclient/client.go, packages/data-connect-hub/bff/internal/integrations/httpclient/http.go, packages/data-connect-hub/bff/internal/proxy/tls.go, packages/data-connect-hub/bff/internal/proxy/websocket.go, packages/data-registry/bff/internal/integrations/bffclient/client.go, packages/data-registry/bff/internal/integrations/httpclient/http.go, packages/data-registry/bff/internal/proxy/tls.go, packages/data-registry/bff/internal/proxy/websocket.go, packages/eval-hub/bff/internal/integrations/connectionprobe/client.go, packages/eval-hub/bff/internal/integrations/evalhub/evalhub_client.go, packages/eval-hub/bff/internal/integrations/httpclient/http.go, packages/gen-ai/bff/internal/api/app.go, packages/gen-ai/bff/internal/integrations/bffclient/client.go, packages/gen-ai/bff/internal/integrations/externalmodels/client.go, packages/gen-ai/bff/internal/integrations/http.go, packages/gen-ai/bff/internal/integrations/kubernetes/otel_config_manager.go, packages/gen-ai/bff/internal/integrations/llamastack/llamastack_client.go, packages/gen-ai/bff/internal/integrations/mcp/transport_factory.go, packages/gen-ai/bff/internal/integrations/mlflow/factory.go, packages/gen-ai/bff/internal/integrations/mlflow/mlflowmocks/mlflow_process.go, packages/gen-ai/bff/internal/integrations/nemo/nemo_client.go, packages/maas/bff/internal/helpers/maas_discovery.go, packages/maas/bff/internal/integrations/httpclient/http.go, packages/maas/bff/internal/integrations/maas/maas_client.go, packages/mlflow/bff/internal/integrations/bffclient/client.go, packages/mlflow/bff/internal/integrations/mlflow/factory.go, packages/model-registry/upstream/bff/internal/integrations/bffclient/client.go, packages/model-registry/upstream/bff/internal/integrations/bffclient/factory.go, packages/model-registry/upstream/bff/internal/integrations/httpclient/http.go, packages/notebooks/upstream/workspaces/backend/cmd/main.go, packages/notebooks/upstream/workspaces/backend/internal/server/server.go, packages/notebooks/upstream/workspaces/controller/cmd/main.go, packages/notebooks/upstream/workspaces/controller/pkg/tls/tls.go, pkg/tls/certreload.go, pkg/tls/reload.go, pkg/tls/tls.go]
- **dependency-signal**: tls-config targets google.golang.org/grpc/credentials: TLS configuration import [source: packages/autorag/bff/internal/integrations/vectordb/milvus.go]
### supply_chain

- **unresolved**: No complete deterministic evidence family was extracted; targeted source/configuration review may be required [source: coverage:supply_chain]
