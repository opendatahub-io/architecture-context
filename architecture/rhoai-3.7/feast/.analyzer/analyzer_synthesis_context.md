# Analyzer Synthesis Context: feast

This file is a bounded, source-linked projection. Read it before the full analyzer JSON. It does not replace the authoritative JSON.

## Coverage Findings

- **crds (observed)**: 2 crds facts extracted [source: infra/feast-operator/api/v1alpha1/featurestore_types.go:736, infra/feast-operator/config/crd/bases/feast.dev_featurestores.yaml:2]
- **grpc_services (observed)**: 71 grpc_services facts extracted [source: go/main.go:194, go/main.go:196, protos/feast/registry/RegistryServer.proto:100, protos/feast/registry/RegistryServer.proto:101, protos/feast/registry/RegistryServer.proto:104, protos/feast/registry/RegistryServer.proto:105, protos/feast/registry/RegistryServer.proto:108, protos/feast/registry/RegistryServer.proto:109, protos/feast/registry/RegistryServer.proto:25, protos/feast/registry/RegistryServer.proto:26, protos/feast/registry/RegistryServer.proto:27, protos/feast/registry/RegistryServer.proto:28, protos/feast/registry/RegistryServer.proto:31, protos/feast/registry/RegistryServer.proto:32, protos/feast/registry/RegistryServer.proto:33, protos/feast/registry/RegistryServer.proto:34, protos/feast/registry/RegistryServer.proto:35, protos/feast/registry/RegistryServer.proto:38, protos/feast/registry/RegistryServer.proto:39, protos/feast/registry/RegistryServer.proto:40, protos/feast/registry/RegistryServer.proto:41, protos/feast/registry/RegistryServer.proto:44, protos/feast/registry/RegistryServer.proto:45, protos/feast/registry/RegistryServer.proto:48, protos/feast/registry/RegistryServer.proto:49, protos/feast/registry/RegistryServer.proto:52, protos/feast/registry/RegistryServer.proto:53, protos/feast/registry/RegistryServer.proto:56, protos/feast/registry/RegistryServer.proto:57, protos/feast/registry/RegistryServer.proto:60, protos/feast/registry/RegistryServer.proto:61, protos/feast/registry/RegistryServer.proto:62, protos/feast/registry/RegistryServer.proto:63, protos/feast/registry/RegistryServer.proto:66, protos/feast/registry/RegistryServer.proto:67, protos/feast/registry/RegistryServer.proto:68, protos/feast/registry/RegistryServer.proto:69, protos/feast/registry/RegistryServer.proto:72, protos/feast/registry/RegistryServer.proto:73, protos/feast/registry/RegistryServer.proto:74, protos/feast/registry/RegistryServer.proto:75, protos/feast/registry/RegistryServer.proto:78, protos/feast/registry/RegistryServer.proto:79, protos/feast/registry/RegistryServer.proto:80, protos/feast/registry/RegistryServer.proto:81, protos/feast/registry/RegistryServer.proto:84, protos/feast/registry/RegistryServer.proto:85, protos/feast/registry/RegistryServer.proto:86, protos/feast/registry/RegistryServer.proto:87, protos/feast/registry/RegistryServer.proto:90, protos/feast/registry/RegistryServer.proto:91, protos/feast/registry/RegistryServer.proto:92, protos/feast/registry/RegistryServer.proto:93, protos/feast/registry/RegistryServer.proto:94, protos/feast/registry/RegistryServer.proto:96, protos/feast/registry/RegistryServer.proto:97, protos/feast/registry/RegistryServer.proto:98, protos/feast/registry/RegistryServer.proto:99, protos/feast/serving/Connector.proto:22, protos/feast/serving/GrpcServer.proto:33, protos/feast/serving/GrpcServer.proto:35, protos/feast/serving/GrpcServer.proto:36, protos/feast/serving/ServingService.proto:30, protos/feast/serving/ServingService.proto:32, protos/feast/serving/TransformationService.proto:25, protos/feast/serving/TransformationService.proto:27, protos/feast/third_party/grpc/health/v1/HealthService.proto:22, sdk/python/feast/infra/contrib/grpc_server.py:177, sdk/python/feast/registry_server.py:2152, sdk/python/feast/registry_server.py:2157, sdk/python/feast/transformation_server.py:70]
- **http_endpoints (observed)**: 157 http_endpoints facts extracted [source: go/internal/feast/server/http_server.go:387, go/internal/feast/server/http_server.go:388, go/internal/feast/server/http_server.go:401, go/internal/feast/server/http_server.go:402, go/main.go:204, go/main.go:264, infra/feast-operator/cmd/main.go:318, infra/feast-operator/cmd/main.go:322, sdk/python/feast/api/data_catalog/assets.py:39, sdk/python/feast/api/data_catalog/config.py:103, sdk/python/feast/api/data_catalog/config.py:89, sdk/python/feast/api/data_catalog/connection_assets.py:49, sdk/python/feast/api/data_catalog/generic_tables.py:108, sdk/python/feast/api/data_catalog/generic_tables.py:135, sdk/python/feast/api/data_catalog/generic_tables.py:185, sdk/python/feast/api/data_catalog/generic_tables.py:200, sdk/python/feast/api/data_catalog/generic_tables.py:260, sdk/python/feast/api/data_catalog/labels.py:55, sdk/python/feast/api/data_catalog/labels.py:64, sdk/python/feast/api/data_catalog/labels.py:82, sdk/python/feast/api/data_catalog/namespaces.py:100, sdk/python/feast/api/data_catalog/namespaces.py:108, sdk/python/feast/api/data_catalog/namespaces.py:137, sdk/python/feast/api/data_catalog/namespaces.py:60, sdk/python/feast/api/data_catalog/namespaces.py:66, sdk/python/feast/api/data_catalog/namespaces.py:77, sdk/python/feast/api/data_catalog/namespaces.py:93, sdk/python/feast/api/data_catalog/search.py:211, sdk/python/feast/api/data_catalog/tables.py:169, sdk/python/feast/api/data_catalog/tables.py:193, sdk/python/feast/api/data_catalog/tables.py:202, sdk/python/feast/api/data_catalog/tables.py:216, sdk/python/feast/api/data_catalog/tables.py:229, sdk/python/feast/api/data_catalog/tables.py:239, sdk/python/feast/api/data_catalog/tables.py:249, sdk/python/feast/api/data_catalog/volumes.py:106, sdk/python/feast/api/data_catalog/volumes.py:126, sdk/python/feast/api/data_catalog/volumes.py:173, sdk/python/feast/api/data_catalog/volumes.py:188, sdk/python/feast/api/data_catalog/volumes.py:202, sdk/python/feast/api/data_catalog/volumes.py:258, sdk/python/feast/api/registry/rest/__init__.py:35, sdk/python/feast/api/registry/rest/compute_engines.py:166, sdk/python/feast/api/registry/rest/compute_engines.py:220, sdk/python/feast/api/registry/rest/compute_engines.py:272, sdk/python/feast/api/registry/rest/data_sources.py:128, sdk/python/feast/api/registry/rest/data_sources.py:162, sdk/python/feast/api/registry/rest/data_sources.py:187, sdk/python/feast/api/registry/rest/data_sources.py:256, sdk/python/feast/api/registry/rest/data_sources.py:346, sdk/python/feast/api/registry/rest/data_sources.py:360, sdk/python/feast/api/registry/rest/entities.py:154, sdk/python/feast/api/registry/rest/entities.py:180, sdk/python/feast/api/registry/rest/entities.py:39, sdk/python/feast/api/registry/rest/entities.py:71, sdk/python/feast/api/registry/rest/entities.py:96, sdk/python/feast/api/registry/rest/feature_services.py:118, sdk/python/feast/api/registry/rest/feature_services.py:186, sdk/python/feast/api/registry/rest/feature_services.py:207, sdk/python/feast/api/registry/rest/feature_services.py:55, sdk/python/feast/api/registry/rest/feature_services.py:93, sdk/python/feast/api/registry/rest/feature_views.py:152, sdk/python/feast/api/registry/rest/feature_views.py:266, sdk/python/feast/api/registry/rest/feature_views.py:344, sdk/python/feast/api/registry/rest/feature_views.py:410, sdk/python/feast/api/registry/rest/feature_views.py:94, sdk/python/feast/api/registry/rest/features.py:106, sdk/python/feast/api/registry/rest/features.py:136, sdk/python/feast/api/registry/rest/features.py:174, sdk/python/feast/api/registry/rest/features.py:22, sdk/python/feast/api/registry/rest/features.py:59, sdk/python/feast/api/registry/rest/label_views.py:112, sdk/python/feast/api/registry/rest/label_views.py:20, sdk/python/feast/api/registry/rest/label_views.py:57, sdk/python/feast/api/registry/rest/lineage.py:108, sdk/python/feast/api/registry/rest/lineage.py:199, sdk/python/feast/api/registry/rest/lineage.py:235, sdk/python/feast/api/registry/rest/lineage.py:24, sdk/python/feast/api/registry/rest/lineage.py:62, sdk/python/feast/api/registry/rest/metrics.py:268, sdk/python/feast/api/registry/rest/metrics.py:417, sdk/python/feast/api/registry/rest/metrics.py:64, sdk/python/feast/api/registry/rest/monitoring.py:190, sdk/python/feast/api/registry/rest/monitoring.py:250, sdk/python/feast/api/registry/rest/monitoring.py:284, sdk/python/feast/api/registry/rest/monitoring.py:324, sdk/python/feast/api/registry/rest/monitoring.py:345, sdk/python/feast/api/registry/rest/monitoring.py:369, sdk/python/feast/api/registry/rest/monitoring.py:403, sdk/python/feast/api/registry/rest/monitoring.py:433, sdk/python/feast/api/registry/rest/monitoring.py:461, sdk/python/feast/api/registry/rest/monitoring.py:487, sdk/python/feast/api/registry/rest/monitoring.py:509, sdk/python/feast/api/registry/rest/permissions.py:137, sdk/python/feast/api/registry/rest/permissions.py:163, sdk/python/feast/api/registry/rest/permissions.py:195, sdk/python/feast/api/registry/rest/permissions.py:228, sdk/python/feast/api/registry/rest/projects.py:20, sdk/python/feast/api/registry/rest/projects.py:33, sdk/python/feast/api/registry/rest/projects.py:70, sdk/python/feast/api/registry/rest/rest_utils.py:262, sdk/python/feast/api/registry/rest/saved_datasets.py:122, sdk/python/feast/api/registry/rest/saved_datasets.py:175, sdk/python/feast/api/registry/rest/saved_datasets.py:217, sdk/python/feast/api/registry/rest/saved_datasets.py:231, sdk/python/feast/api/registry/rest/saved_datasets.py:257, sdk/python/feast/api/registry/rest/saved_datasets.py:315, sdk/python/feast/api/registry/rest/saved_datasets.py:366, sdk/python/feast/api/registry/rest/saved_datasets.py:510, sdk/python/feast/api/registry/rest/saved_datasets.py:523, sdk/python/feast/api/registry/rest/search.py:33, sdk/python/feast/api/registry/rest/system.py:18, sdk/python/feast/feature_server.py:1003, sdk/python/feast/feature_server.py:1011, sdk/python/feast/feature_server.py:1017, sdk/python/feast/feature_server.py:1026, sdk/python/feast/feature_server.py:1086, sdk/python/feast/feature_server.py:1180, sdk/python/feast/feature_server.py:669, sdk/python/feast/feature_server.py:760, sdk/python/feast/feature_server.py:769, sdk/python/feast/feature_server.py:785, sdk/python/feast/feature_server.py:800, sdk/python/feast/feature_server.py:820, sdk/python/feast/feature_server.py:880, sdk/python/feast/feature_server.py:988, sdk/python/feast/openlineage/consumer.py:144, sdk/python/feast/openlineage/consumer.py:182, sdk/python/feast/openlineage/consumer.py:207, sdk/python/feast/openlineage/consumer.py:227, sdk/python/feast/openlineage/consumer.py:234, sdk/python/feast/openlineage/consumer.py:241, sdk/python/feast/openlineage/consumer.py:273, sdk/python/feast/openlineage/consumer.py:282, sdk/python/feast/openlineage/consumer.py:402, sdk/python/feast/openlineage/consumer.py:422, sdk/python/feast/openlineage/consumer.py:441, sdk/python/feast/openlineage/consumer.py:457, sdk/python/feast/openlineage/consumer.py:477, sdk/python/feast/openlineage/consumer.py:490, sdk/python/feast/openlineage/consumer.py:510, sdk/python/feast/openlineage/consumer.py:93, sdk/python/feast/ui_server.py:1023, sdk/python/feast/ui_server.py:1126, sdk/python/feast/ui_server.py:1206, sdk/python/feast/ui_server.py:1210, sdk/python/feast/ui_server.py:199, sdk/python/feast/ui_server.py:246, sdk/python/feast/ui_server.py:350, sdk/python/feast/ui_server.py:502, sdk/python/feast/ui_server.py:669, sdk/python/feast/ui_server.py:699, sdk/python/feast/ui_server.py:730, sdk/python/feast/ui_server.py:769, sdk/python/feast/ui_server.py:812, sdk/python/feast/ui_server.py:914, sdk/python/feast/ui_server.py:918]
- **services (observed)**: 2 services facts extracted [source: infra/feast-operator/config/default/metrics_service.yaml:1, sdk/python/feast/ui_server.py:1206]
- **ingress (confirmed-empty)**: 0 ingress facts extracted
- **webhooks (not-verified)**: 0 webhooks facts extracted; absence is not proven by the available coverage

## Deterministic Cross-References

- **controller**: FeatureStoreReconciler —watches-reference→ /v1/ConfigMap; /v1/ConfigMap [source: infra/feast-operator/internal/controller/capabilities/capabilities.go:102, infra/feast-operator/internal/controller/featurestore_controller.go:914]
- **controller**: FeatureStoreReconciler —watches-reference→ /v1/PersistentVolumeClaim; /v1/PersistentVolumeClaim [source: infra/feast-operator/internal/controller/featurestore_controller.go:917, infra/feast-operator/internal/controller/services/services.go:220]
- **controller**: FeatureStoreReconciler —watches-reference→ /v1/ServiceAccount; /v1/ServiceAccount [source: infra/feast-operator/internal/controller/featurestore_controller.go:918, infra/feast-operator/internal/controller/services/batch_engine_rbac.go:225]
- **controller**: FeatureStoreReconciler —watches-reference→ api/v1/FeatureStore; api/v1/FeatureStore [source: infra/feast-operator/internal/controller/featurestore_controller.go:143, infra/feast-operator/internal/controller/featurestore_controller.go:913]
- **controller**: FeatureStoreReconciler —watches-reference→ apps/v1/Deployment; apps/v1/Deployment [source: infra/feast-operator/internal/controller/featurestore_controller.go:915, infra/feast-operator/internal/controller/services/services.go:1586]
- **controller**: FeatureStoreReconciler —watches-reference→ autoscaling/v2/HorizontalPodAutoscaler; autoscaling/v2/HorizontalPodAutoscaler [source: infra/feast-operator/internal/controller/featurestore_controller.go:922, infra/feast-operator/internal/controller/services/scaling.go:82]
- **controller**: FeatureStoreReconciler —watches-reference→ networking.k8s.io/v1/NetworkPolicy; networking.k8s.io/v1/NetworkPolicy [source: infra/feast-operator/internal/controller/featurestore_controller.go:924, infra/feast-operator/internal/controller/services/network_policy.go:654]
- **controller**: FeatureStoreReconciler —watches-reference→ policy/v1/PodDisruptionBudget; policy/v1/PodDisruptionBudget [source: infra/feast-operator/internal/controller/featurestore_controller.go:923, infra/feast-operator/internal/controller/services/scaling.go:205]
- **controller**: FeatureStoreReconciler —watches-reference→ rbac.authorization.k8s.io/v1/Role; rbac.authorization.k8s.io/v1/Role [source: infra/feast-operator/internal/controller/access/rbac.go:183, infra/feast-operator/internal/controller/featurestore_controller.go:920]
- **controller**: FeatureStoreReconciler —watches-reference→ rbac.authorization.k8s.io/v1/RoleBinding; rbac.authorization.k8s.io/v1/RoleBinding [source: infra/feast-operator/internal/controller/access/rbac.go:113, infra/feast-operator/internal/controller/featurestore_controller.go:919]
- **controller**: NotebookConfigMapReconciler —watches-reference→ /v1/ConfigMap; /v1/ConfigMap [source: infra/feast-operator/internal/controller/capabilities/capabilities.go:102, infra/feast-operator/internal/controller/notebook_configmap_controller.go:496]
- **controller**: NotebookConfigMapReconciler —watches-reference→ api/v1/FeatureStore; api/v1/FeatureStore [source: infra/feast-operator/internal/controller/featurestore_controller.go:143, infra/feast-operator/internal/controller/notebook_configmap_controller.go:503]

## Behavioral Evidence

- **conditional-metrics-enforcement (unresolved)** controller-runtime metrics: controller-runtime metrics serving surface; limitations=The controller-runtime manager Metrics binding does not use one direct lexical options object with a stable SecureServing condition [source: infra/feast-operator/cmd/main.go:186-186]

## Gap Evidence Index

### authentication

- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `go/embedded/online_features.go`:322 (None, gRPC services (Go))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `go/internal/feast/server/http_server.go`:387 (/get-online-features (Go HTTP), None)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `go/internal/feast/server/http_server.go`:388 (/health (Go HTTP), None)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `infra/feast-operator/api/v1alpha1/featurestore_types.go`:638 (Configurable: Kubernetes RBAC or OIDC, Feast services (CRD-configured))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** How is this runtime security control wired to the serving surface?
  **Expected signal:** flag/default, certificate, middleware, or enforcement point
  **Candidate:** `infra/feast-operator/cmd/main.go`:175 (controller-runtime metrics, controller-runtime metrics authn/authz filter)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `infra/feast-operator/cmd/main.go`:175 (:8443/metrics, TokenReview + SubjectAccessReview (controller-runtime authn/authz filter))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Under which configuration branch does the metrics serving surface install authentication and authorization?
  **Expected signal:** a direct SecureServing condition and controller-runtime authn/authz FilterProvider assignment
  **Candidate:** `infra/feast-operator/cmd/main.go`:186-186 (controller-runtime metrics, controller-runtime metrics serving surface)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `infra/feast-operator/cmd/main.go`:318 (:8081/healthz, None)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `infra/feast-operator/cmd/main.go`:322 (:8081/readyz, None)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `infra/feast-operator/internal/controller/services/util.go`:436 (Kubernetes API, ServiceAccount token (in-cluster))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is authentication enforced for this surface, and is it conditional?
  **Expected signal:** middleware, filter, policy, or enforcement branch
  **Candidate:** `sdk/python/feast/ui_server.py`:1206 (HTTP API, None (no auth middleware detected))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### authorization

- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/featurestore_editor_role.yaml`:2 (feast-operator-featurestore-editor-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/featurestore_editor_role.yaml`:2 (featurestore-editor-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/featurestore_viewer_role.yaml`:2 (feast-operator-featurestore-viewer-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/featurestore_viewer_role.yaml`:2 (featurestore-viewer-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/leader_election_role.yaml`:2 (feast-operator-leader-election-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/leader_election_role.yaml`:2 (leader-election-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (feast-operator-manager-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/metrics_auth_role.yaml`:1 (feast-operator-metrics-auth-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/metrics_auth_role.yaml`:1 (metrics-auth-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/metrics_reader_role.yaml`:1 (feast-operator-metrics-reader)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/metrics_reader_role.yaml`:1 (metrics-reader)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which controller, handler, or service account exercises this RBAC policy?
  **Expected signal:** role rules, binding subject, handler, or controller identity
  **Candidate:** `infra/feast-operator/config/rbac/role.yaml`:2 (manager-role)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### configuration_lifecycle

- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfiles/Dockerfile.feast-mcp.konflux`:50 (Dockerfiles/Dockerfile.feast-mcp.konflux:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfiles/Dockerfile.feast-mcp.konflux`:51 (Dockerfiles/Dockerfile.feast-mcp.konflux:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `Dockerfiles/Dockerfile.feast-operator.konflux`:30 (Dockerfiles/Dockerfile.feast-operator.konflux:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `go/infra/docker/feature-server/Dockerfile`:49 (go/infra/docker/feature-server/Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `infra/feast-operator/Dockerfile`:31 (infra/feast-operator/Dockerfile:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `java/infra/docker/feature-server/Dockerfile`:37 (java/infra/docker/feature-server/Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `java/infra/docker/feature-server/Dockerfile.dev`:11 (java/infra/docker/feature-server/Dockerfile.dev:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `java/serving/src/test/resources/docker-compose/feast10/Dockerfile`:16 (java/serving/src/test/resources/docker-compose/feast10/Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `sdk/python/feast/infra/compute_engines/aws_lambda/Dockerfile`:25 (sdk/python/feast/infra/compute_engines/aws_lambda/Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `sdk/python/feast/infra/transformation_servers/Dockerfile`:21 (sdk/python/feast/infra/transformation_servers/Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `sdk/python/feast/mcp/docker/Dockerfile`:23 (sdk/python/feast/mcp/docker/Dockerfile:ENTRYPOINT)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What lifecycle, command, probes, and deployment configuration surround this entrypoint?
  **Expected signal:** main command, startup path, probe, signal handling, or workload mapping
  **Candidate:** `sdk/python/feast/mcp/docker/Dockerfile`:24 (sdk/python/feast/mcp/docker/Dockerfile:CMD)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### egress

- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `go/internal/feast/onlinestore/postgresonlinestore.go`:35 (PostgreSQL, pgx connection pool)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `go/internal/feast/onlinestore/redisonlinestore.go`:124 (Redis/Valkey, go-redis client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `go/internal/feast/registry/gcs.go`:47 (GCS storage client, Google Cloud Storage)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `go/internal/feast/registry/s3.go`:43 (AWS SDK S3 client, S3-compatible storage)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this external connection made and how are TLS/authentication configured?
  **Expected signal:** request/client construction, endpoint, TLS, or credential use
  **Candidate:** `infra/feast-operator/go.mod` (Kubernetes API, Kubernetes resource operations)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What target, credentials, TLS settings, and failure behavior does this client use?
  **Expected signal:** runtime client construction and target configuration
  **Candidate:** `infra/feast-operator/internal/controller/services/util.go`:436 (Kubernetes API, client-go discovery client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### grpc_services

- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `go/main.go`:194 (ServingService, go/embedded)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `go/main.go`:196 (Health, go/embedded)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:25 (feast.registry.RegistryServer/ApplyEntity)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:31 (feast.registry.RegistryServer/ApplyDataSource)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:38 (feast.registry.RegistryServer/ApplyFeatureView)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:60 (feast.registry.RegistryServer/ApplyFeatureService)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:84 (feast.registry.RegistryServer/ApplyPermission)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:90 (feast.registry.RegistryServer/ApplyProject)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/registry/RegistryServer.proto`:94 (feast.registry.RegistryServer/ApplyMaterialization)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/serving/GrpcServer.proto`:33 (GrpcFeatureServer/Push)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/serving/GrpcServer.proto`:35 (GrpcFeatureServer/WriteToOnlineStore)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this gRPC service registered and which interceptors or credentials apply?
  **Expected signal:** service registration, interceptor, TLS, or credential configuration
  **Candidate:** `protos/feast/serving/GrpcServer.proto`:36 (GrpcFeatureServer/GetOnlineFeatures)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### http_endpoints

- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `go/internal/feast/server/http_server.go`:387 (/get-online-features, Unknown, go/internal/feast/server)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `go/internal/feast/server/http_server.go`:388 (/health, Unknown, go/internal/feast/server)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `go/internal/feast/server/http_server.go`:401 (/get-online-features, Unknown, go/internal/feast/server)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `go/internal/feast/server/http_server.go`:402 (/health, Unknown, go/internal/feast/server)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `go/main.go`:204 (/metrics, Unknown, go)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `go/main.go`:264 (/metrics, Unknown, go)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `infra/feast-operator/cmd/main.go`:318 (/healthz, GET, cmd)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `infra/feast-operator/cmd/main.go`:322 (/readyz, GET, cmd)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `sdk/python/feast/ui_server.py`:1126 (/api/mlflow-feature-models, GET)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `sdk/python/feast/ui_server.py`:1206 (/, GET)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `sdk/python/feast/ui_server.py`:502 (/active-learning/candidates, POST)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Does this endpoint have additional dynamic routes or a concrete handler/owner?
  **Expected signal:** route registration, handler binding, middleware, or owner symbol
  **Candidate:** `sdk/python/feast/ui_server.py`:812 (/annotation-config/{label_view_name}, GET)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### integration_points

- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `go/internal/feast/onlinestore/postgresonlinestore.go`:35 (Database client, PostgreSQL)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `go/internal/feast/onlinestore/redisonlinestore.go`:124 (Exchange client, Redis/Valkey)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `go/internal/feast/registry/gcs.go`:47 (File storage client, Google Cloud Storage)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `go/internal/feast/registry/s3.go`:43 (File storage client, S3-compatible storage)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD CRUD, Kubeflow Notebooks)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD CRUD, prometheus-operator)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD Watch, Feast FeatureStore CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD Watch, MLflow CR)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD Watch, OLM (operators.coreos.com))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD Watch, OpenShift Routes)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `infra/scripts/cleanup_ci.py`:1 (AWS (S3-compatible storage), Python SDK client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What runtime call or protocol realizes this integration?
  **Expected signal:** client construction, request path, protocol, or failure handling
  **Candidate:** `sdk/python/feast/infra/offline_stores/bigquery.py`:79 (Google Cloud Storage, Python SDK client)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### internal_dependencies

- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD CRUD, Kubeflow Notebooks (kubeflow.org))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD CRUD, prometheus-operator)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD Watch, Feast (feast.dev))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml`:1 (CRD Watch, MLflow (mlflow.opendatahub.io))
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `infra/feast-operator/go.mod` (Go Library, odh-platform-utilities)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What source-backed runtime behavior uses this component reference?
  **Expected signal:** client, API, watch, or configuration handoff
  **Candidate:** `infra/feast-operator/internal/controller/access/access.go`:42 (/v1/Namespace, get, update operations by FeastServices)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What source-backed runtime behavior uses this component reference?
  **Expected signal:** client, API, watch, or configuration handoff
  **Candidate:** `infra/feast-operator/internal/controller/capabilities/capabilities.go`:102 (/v1/ConfigMap, create, delete, get, list, update operations by FeastServices, FeatureStoreReconciler, NotebookConfigMapReconciler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `infra/feast-operator/internal/controller/services/platform.go`:24 (Go library, odh-platform-utilities)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** What source-backed runtime behavior uses this component reference?
  **Expected signal:** client, API, watch, or configuration handoff
  **Candidate:** `infra/feast-operator/internal/controller/services/services.go`:220 (/v1/PersistentVolumeClaim, get operations by FeastServices)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `sdk/python/feast/credentials.py`:281 (Kubernetes API, Python client library)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `sdk/python/feast/errors.py`:10 (Python library, gRPC framework)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Where is this internal dependency invoked and what is the interaction boundary?
  **Expected signal:** import, client call, queue, or controller handoff
  **Candidate:** `sdk/python/feast/infra/ray_initializer.py`:27 (Python client library, Ray)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### kubernetes_relationships

- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:913 (FeatureStoreReconciler, api/v1/FeatureStore)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:914 (/v1/ConfigMap, FeatureStoreReconciler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:915 (FeatureStoreReconciler, apps/v1/Deployment)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:916 (/v1/Service, FeatureStoreReconciler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:917 (/v1/PersistentVolumeClaim, FeatureStoreReconciler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:918 (/v1/ServiceAccount, FeatureStoreReconciler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:921 (FeatureStoreReconciler, batch/v1/CronJob)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:922 (FeatureStoreReconciler, autoscaling/v2/HorizontalPodAutoscaler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:924 (FeatureStoreReconciler, networking.k8s.io/v1/NetworkPolicy)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/featurestore_controller.go`:925 (FeatureStoreReconciler, api/v1/FeatureStore)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/notebook_configmap_controller.go`:496 (/v1/ConfigMap, NotebookConfigMapReconciler)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which client/resource relationship implements this controller watch, and under what condition?
  **Expected signal:** watch registration, GVK, resource operations, or conditional branch
  **Candidate:** `infra/feast-operator/internal/controller/notebook_configmap_controller.go`:503 (NotebookConfigMapReconciler, api/v1/FeatureStore)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
### services

- **Question:** Which container listener, probe, and service mapping expose this workload?
  **Expected signal:** container port, probe, service account, or lifecycle configuration
  **Candidate:** `infra/feast-operator/config/default/manager_metrics_patch.yaml`:1 (feast-operator-controller-manager)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which workload owns this Service and does its target port match a runtime listener?
  **Expected signal:** selector, target deployment, port mapping, or listener
  **Candidate:** `infra/feast-operator/config/default/metrics_service.yaml`:1 (feast-operator-controller-manager, feast-operator-controller-manager-metrics-service)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship
- **Question:** Which workload owns this Service and does its target port match a runtime listener?
  **Expected signal:** selector, target deployment, port mapping, or listener
  **Candidate:** `sdk/python/feast/ui_server.py`:1206 (feast)
  **Status:** candidate; **Limitations:** candidate location only; source inspection is required to establish the relationship

## Section Evidence

### authentication

- /get-online-features (Go HTTP) methods=POST mechanism=None enforcement=N/A policy=Bounded net/http handler chain has no authentication enforcement; pass-through middleware: metricsMiddleware, recoverMiddleware [source: go/internal/feast/server/http_server.go:387]
- /health (Go HTTP) methods=GET mechanism=None enforcement=N/A policy=Bounded net/http handler chain has no authentication enforcement; pass-through middleware: metricsMiddleware [source: go/internal/feast/server/http_server.go:388]
- :8081/healthz methods=GET mechanism=None enforcement=N/A policy=Kubernetes health probe; unauthenticated by design [source: infra/feast-operator/cmd/main.go:318]
- :8081/readyz methods=GET mechanism=None enforcement=N/A policy=Kubernetes readiness probe; unauthenticated by design [source: infra/feast-operator/cmd/main.go:322]
- :8443/metrics methods=GET mechanism=TokenReview + SubjectAccessReview (controller-runtime authn/authz filter) enforcement=controller-runtime metrics authn/authz filter policy=RBAC via feast-operator-metrics-auth-role; exposed by Service feast-operator-controller-manager-metrics-service; controller-runtime generated self-signed TLS certificate [source: infra/feast-operator/cmd/main.go:175]
- Feast services (CRD-configured) methods=ALL mechanism=Configurable: Kubernetes RBAC or OIDC enforcement=CRD-selected service authorization policy=Exactly one of Kubernetes RBAC roles or an OIDC Secret reference is required [source: infra/feast-operator/api/v1alpha1/featurestore_types.go:638]
- HTTP API methods=All mechanism=None (no auth middleware detected) enforcement=FastAPI/Starlette application policy=No authentication middleware registered [source: sdk/python/feast/ui_server.py:1206]
- Kubernetes API methods=REST mechanism=ServiceAccount token (in-cluster) enforcement=kube-apiserver policy=RBAC enforced via feast-operator-manager-role ClusterRole; SA feast-operator-controller-manager [source: infra/feast-operator/internal/controller/services/util.go:436]
- gRPC services (Go) methods=ALL mechanism=None enforcement=N/A policy=Bounded grpc.NewServer option set contains only observability interceptors; no authentication interceptor configured [source: go/embedded/online_features.go:322]
### http_endpoints

- DELETE /data_sources/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/data_sources.py:346]
- DELETE /entities/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/entities.py:180]
- DELETE /feature_services/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_services.py:207]
- DELETE /feature_views/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_views.py:410]
- GET / on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:1206]
- GET /annotation-config/{label_view_name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:812]
- GET /api/mlflow-feature-models on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:1126]
- GET /api/mlflow-feature-usage on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:1023]
- GET /api/mlflow-runs on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:918]
- GET /chat on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/feature_server.py:1017]
- GET /compute_engines on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/compute_engines.py:166]
- GET /compute_engines/all on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/compute_engines.py:220]
- GET /data_sources on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/data_sources.py:128]
- GET /data_sources/all on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/data_sources.py:162]
- GET /data_sources/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/data_sources.py:187]
- GET /entities on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/entities.py:39]
- GET /entities/all on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/entities.py:71]
- GET /entities/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/entities.py:96]
- GET /feature_services on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_services.py:55]
- GET /feature_services/all on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_services.py:93]
- GET /feature_services/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_services.py:118]
- GET /feature_views on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_views.py:266]
- GET /feature_views/all on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_views.py:94]
- GET /feature_views/{name} on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_views.py:152]
- GET /healthz on port ; transport=HTTP/1.1 encryption= auth= owner=cmd [source: infra/feast-operator/cmd/main.go:318]
- GET /readyz on port ; transport=HTTP/1.1 encryption= auth= owner=cmd [source: infra/feast-operator/cmd/main.go:322]
- POST /active-learning/candidates on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:502]
- POST /batch-push on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/ui_server.py:669]
- POST /chat on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/feature_server.py:1011]
- POST /data_sources on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/data_sources.py:256]
- POST /data_sources/{name}/validate on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/data_sources.py:360]
- POST /entities on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/entities.py:154]
- POST /feature_services on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_services.py:186]
- POST /feature_views on port 6566/TCP; transport= encryption=Configurable auth=Unknown owner= [source: sdk/python/feast/api/registry/rest/feature_views.py:344]
- Unknown /get-online-features on port ; transport=HTTP/1.1 encryption= auth= owner=go/internal/feast/server [source: go/internal/feast/server/http_server.go:387]
- Unknown /get-online-features on port ; transport=HTTP/1.1 encryption= auth= owner=go/internal/feast/server [source: go/internal/feast/server/http_server.go:401]
- Unknown /health on port ; transport=HTTP/1.1 encryption= auth= owner=go/internal/feast/server [source: go/internal/feast/server/http_server.go:402]
- Unknown /health on port ; transport=HTTP/1.1 encryption= auth= owner=go/internal/feast/server [source: go/internal/feast/server/http_server.go:388]
- Unknown /metrics on port ; transport=HTTP/1.1 encryption= auth= owner=go [source: go/main.go:264]
- Unknown /metrics on port ; transport=HTTP/1.1 encryption= auth= owner=go [source: go/main.go:204]
### integrations

- AWS (S3-compatible storage) interaction=Python SDK client role=runtime-integration protocol=HTTPS purpose=AWS service operations via boto3 [source: infra/scripts/cleanup_ci.py:1]
- Feast FeatureStore CR interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read feature store instances [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- Google Cloud Storage interaction=File storage client role=runtime-integration protocol=HTTP/HTTPS purpose=Runtime object storage [source: go/internal/feast/registry/gcs.go:47]
- Google Cloud Storage interaction=Python SDK client role=runtime-integration protocol=HTTPS purpose=GCS operations via Python SDK [source: sdk/python/feast/infra/offline_stores/bigquery.py:79]
- Kubeflow Notebooks interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Create and manage notebook workbenches [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- MLflow CR interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Read MLflow instances [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- OLM (operators.coreos.com) interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Operator subscription status [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- OpenShift Routes interaction=CRD Watch role=runtime-integration protocol=HTTPS purpose=Dashboard route status [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- PostgreSQL interaction=Database client role=runtime-integration protocol=TCP purpose=Runtime relational data store [source: go/internal/feast/onlinestore/postgresonlinestore.go:35]
- Redis/Valkey interaction=Exchange client role=runtime-integration protocol=TCP purpose=Runtime queue and key-value data store [source: go/internal/feast/onlinestore/redisonlinestore.go:124]
- S3-compatible storage interaction=File storage client role=runtime-integration protocol=HTTP/HTTPS purpose=Runtime object storage [source: go/internal/feast/registry/s3.go:43]
- prometheus-operator interaction=CRD CRUD role=unknown protocol=HTTPS purpose=Manage Prometheus monitoring resources [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
### internal_dependencies

- Feast (feast.dev) interaction=CRD Watch role=runtime-integration purpose=Read feature store instances [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- Kubeflow Notebooks (kubeflow.org) interaction=CRD CRUD role=unknown purpose=Create and manage notebook workbenches [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- Kubernetes API interaction=Python client library role=runtime-integration purpose=Kubernetes resource operations via Python SDK [source: sdk/python/feast/credentials.py:281]
- MLflow (mlflow.opendatahub.io) interaction=CRD Watch role=runtime-integration purpose=Read MLflow instances [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- Ray interaction=Python client library role=runtime-integration purpose=Distributed compute orchestration via Ray SDK [source: sdk/python/feast/infra/ray_initializer.py:27]
- gRPC framework interaction=Python library role=runtime-library purpose=gRPC transport for service communication [source: sdk/python/feast/errors.py:10]
- odh-platform-utilities interaction=Go Library role=runtime-library purpose=Platform detection, manifest rendering, and deployment helpers [source: infra/feast-operator/go.mod]
- odh-platform-utilities interaction=Go library role=runtime-library purpose=Use runtime packages from github.com/opendatahub-io/odh-platform-utilities [source: infra/feast-operator/internal/controller/services/platform.go:24]
- prometheus-operator interaction=CRD CRUD role=unknown purpose=Manage Prometheus monitoring resources [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
### services

- feast port=6566 target=6566 protocol=TCP encryption= auth= [source: sdk/python/feast/ui_server.py:1206]
- feast-operator-controller-manager-metrics-service port=8443 target=8443 protocol=TCP encryption= auth= [source: infra/feast-operator/config/default/metrics_service.yaml:1]

## Cross-Cutting Evidence

### deployment_topology

- **observed**: Deployment workload feast-operator-controller-manager uses service account feast-operator-controller-manager and 1 container(s) [source: infra/feast-operator/config/default/manager_metrics_patch.yaml:1]
- **observed**: Service feast targets  with 1 port(s) [source: sdk/python/feast/ui_server.py:1206]
- **observed**: Service feast-operator-controller-manager-metrics-service targets feast-operator-controller-manager with 1 port(s) [source: infra/feast-operator/config/default/metrics_service.yaml:1]
### disconnected_deployment

- **unresolved**: No complete deterministic evidence family was extracted; targeted source/configuration review may be required [source: coverage:disconnected_deployment]
### high_availability

- **unresolved**: No complete deterministic evidence family was extracted; targeted source/configuration review may be required [source: coverage:high_availability]
### ingress

- **observed**: HTTP GET /healthz is owned by cmd [source: infra/feast-operator/cmd/main.go:318]
- **observed**: HTTP GET /readyz is owned by cmd [source: infra/feast-operator/cmd/main.go:322]
- **observed**: HTTP Unknown /get-online-features is owned by go/internal/feast/server [source: go/internal/feast/server/http_server.go:387]
- **observed**: HTTP Unknown /health is owned by go/internal/feast/server [source: go/internal/feast/server/http_server.go:388]
- **observed**: HTTP Unknown /metrics is owned by go [source: go/main.go:204]
### security

- **observed**: ALL Feast services (CRD-configured) uses Configurable: Kubernetes RBAC or OIDC at CRD-selected service authorization; policy=Exactly one of Kubernetes RBAC roles or an OIDC Secret reference is required [source: infra/feast-operator/api/v1alpha1/featurestore_types.go:638]
- **observed**: ALL gRPC services (Go) uses None at N/A; policy=Bounded grpc.NewServer option set contains only observability interceptors; no authentication interceptor configured [source: go/embedded/online_features.go:322]
- **observed**: All HTTP API uses None (no auth middleware detected) at FastAPI/Starlette application; policy=No authentication middleware registered [source: sdk/python/feast/ui_server.py:1206]
- **observed**: GET /health (Go HTTP) uses None at N/A; policy=Bounded net/http handler chain has no authentication enforcement; pass-through middleware: metricsMiddleware [source: go/internal/feast/server/http_server.go:388]
- **observed**: GET :8081/healthz uses None at N/A; policy=Kubernetes health probe; unauthenticated by design [source: infra/feast-operator/cmd/main.go:318]
- **observed**: GET :8081/readyz uses None at N/A; policy=Kubernetes readiness probe; unauthenticated by design [source: infra/feast-operator/cmd/main.go:322]
- **observed**: GET :8443/metrics uses TokenReview + SubjectAccessReview (controller-runtime authn/authz filter) at controller-runtime metrics authn/authz filter; policy=RBAC via feast-operator-metrics-auth-role; exposed by Service feast-operator-controller-manager-metrics-service; controller-runtime generated self-signed TLS certificate [source: infra/feast-operator/cmd/main.go:175]
- **observed**: POST /get-online-features (Go HTTP) uses None at N/A; policy=Bounded net/http handler chain has no authentication enforcement; pass-through middleware: metricsMiddleware, recoverMiddleware [source: go/internal/feast/server/http_server.go:387]
- **observed**: RBAC role feast-operator-featurestore-editor-role grants 2 rule(s) [source: infra/feast-operator/config/rbac/featurestore_editor_role.yaml:2]
- **observed**: RBAC role feast-operator-featurestore-viewer-role grants 2 rule(s) [source: infra/feast-operator/config/rbac/featurestore_viewer_role.yaml:2]
- **observed**: RBAC role feast-operator-leader-election-role grants 3 rule(s) [source: infra/feast-operator/config/rbac/leader_election_role.yaml:2]
- **observed**: RBAC role feast-operator-manager-role grants 34 rule(s) [source: infra/feast-operator/config/rbac/manager_role_auth_delegator_bind_patch.yaml:1]
- **observed**: RBAC role feast-operator-metrics-auth-role grants 2 rule(s) [source: infra/feast-operator/config/rbac/metrics_auth_role.yaml:1]
- **observed**: RBAC role feast-operator-metrics-reader grants 1 rule(s) [source: infra/feast-operator/config/rbac/metrics_reader_role.yaml:1]
- **observed**: RBAC role featurestore-editor-role grants 2 rule(s) [source: infra/feast-operator/config/rbac/featurestore_editor_role.yaml:2]
- **observed**: RBAC role featurestore-viewer-role grants 2 rule(s) [source: infra/feast-operator/config/rbac/featurestore_viewer_role.yaml:2]
- **observed**: RBAC role leader-election-role grants 3 rule(s) [source: infra/feast-operator/config/rbac/leader_election_role.yaml:2]
- **observed**: RBAC role manager-role grants 33 rule(s) [source: infra/feast-operator/config/rbac/role.yaml:2]
- **observed**: RBAC role metrics-auth-role grants 2 rule(s) [source: infra/feast-operator/config/rbac/metrics_auth_role.yaml:1]
- **observed**: RBAC role metrics-reader grants 1 rule(s) [source: infra/feast-operator/config/rbac/metrics_reader_role.yaml:1]
- **observed**: REST Kubernetes API uses ServiceAccount token (in-cluster) at kube-apiserver; policy=RBAC enforced via feast-operator-manager-role ClusterRole; SA feast-operator-controller-manager [source: infra/feast-operator/internal/controller/services/util.go:436]
- **dependency-signal**: auth-middleware targets pyjwt: JWT/OAuth authentication library dependency [source: pyproject.toml:48]
- **dependency-signal**: rbac-ref targets kubernetes: Kubernetes client library (RBAC capable) [source: pyproject.toml:102]
- **dependency-signal**: tls-config targets crypto/tls: TLS configuration import [source: go/internal/feast/onlinestore/redisonlinestore.go, infra/feast-operator/cmd/main.go, infra/feast-operator/internal/tls/bootstrap.go]
- **dependency-signal**: tls-config targets cryptography: TLS/cryptography library dependency [source: pyproject.toml:188]
- **dependency-signal**: tls-config targets google.golang.org/grpc/credentials: TLS configuration import [source: go/internal/feast/transformation/transformation_service.go]
### supply_chain

- **unresolved**: No complete deterministic evidence family was extracted; targeted source/configuration review may be required [source: coverage:supply_chain]
