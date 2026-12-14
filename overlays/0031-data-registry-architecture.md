---
id: "0031"
title: RHOAI Data Registry cross-component architecture
status: active
created: 2026-10-07
affects:
  - platform
  - feast
  - feast-module-operator
  - odh-dashboard
  - data-connect-hub
  - rhods-operator
  - kube-rbac-proxy
release:
  - "3.6"
  - "3.7"
  - "next"
provenance:
  - https://redhat.atlassian.net/browse/RHAI-5715
  - https://gitlab.cee.redhat.com/data-strategy/data-registry-production/-/commit/083e368258d8444216a6a2d606a4e18324dab393
  - https://github.com/opendatahub-io/data-registry
  - https://github.com/opendatahub-io/data-registry/tree/main/api-contract
  - https://github.com/opendatahub-io/odh-dashboard/tree/main/packages/data-registry
  - https://github.com/opendatahub-io/feast
  - https://github.com/red-hat-data-services/data-connect-hub
  - https://github.com/opendatahub-io/feast/pull/177
  - https://github.com/opendatahub-io/feast/pull/209
  - https://github.com/opendatahub-io/odh-dashboard/pull/9203
  - https://github.com/opendatahub-io/odh-dashboard/pull/9491
  - https://github.com/opendatahub-io/odh-dashboard/pull/9767
  - https://github.com/opendatahub-io/kube-rbac-proxy/pull/28
  - https://github.com/opendatahub-io/feast-module-operator/pull/27
  - https://github.com/opendatahub-io/opendatahub-operator/pull/4232
author: Brian Gallagher
superseded_by: null
---

## Fact

The **RHOAI Data Registry** is a project-scoped data-asset catalog spanning
the Feast backend, the dashboard's federated React and Go BFF module, and
Kubernetes-delegated authorization. It is a distinct capability from the
Feast Feature Store, Model Registry, and the object storage that holds the
registered data. The [Data Registry repository](https://github.com/opendatahub-io/data-registry)
is the product and API-contract identity: it contains the OpenAPI contract
and user-facing API documentation, while the current runtime implementation
remains in [Open Data Hub Feast](https://github.com/opendatahub-io/feast).

The current architecture evidence is split by maturity:

- **[Merged]** The Feast operator can reconcile an annotation-gated,
  dedicated Data Registry workload and persist registry metadata in
  PostgreSQL ([Feast #177](https://github.com/opendatahub-io/feast/pull/177)).
- **[Merged]** The dashboard provides a dedicated Data Registry module image
  containing the federated React assets and Go BFF, and the dashboard
  operator supplies its backend-discovery ConfigMap ([Dashboard #9203](https://github.com/opendatahub-io/odh-dashboard/pull/9203),
  [#9491](https://github.com/opendatahub-io/odh-dashboard/pull/9491),
  [#9767](https://github.com/opendatahub-io/odh-dashboard/pull/9767)).
- **[Merged]** Data Registry authorization extracts the project
  from the URL path and use it as the namespace in the Kubernetes authorization
  request. `kube-rbac-proxy` provides the path-derived authorization capability
  ([#28](https://github.com/opendatahub-io/kube-rbac-proxy/pull/28)); the Feast
  deployment configures it for the Data Registry routes so the project path,
  authorization namespace, and persistence hierarchy remain aligned.
- **[Observed]** The maintained API exposes a partial Iceberg REST
  Catalog-compatible surface and adds RHOAI collections, generic tables,
  volumes, labels, search, and connection references. It does not implement the
  complete Iceberg REST Catalog; several table mutation and load operations
  remain deliberately unsupported in the merged backend subset
  ([Feast #209](https://github.com/opendatahub-io/feast/pull/209)).
- **[Observed/contract]** An asset may optionally carry one structured
  `connection_ref`: either a DCH `DataConnection` UUID
  (`{type: dch, id: <UUID>}`) or an RHOAI Connection Secret name
  (`{type: rhai, secret_name: <name>}`). The registry stores the reference,
  not the underlying credentials. End-to-end runtime validation and released
  user-interface availability for both variants must be verified separately.
- **[Merged]** The DSC configures Feature Store and Data Registry as independent
  capabilities. The platform operator projects their management states to the
  Feast module operator, which provisions and labels the dedicated
  `rhoai-data-registry` namespace when Data Registry is enabled and defers
  shared operator cleanup while either capability remains enabled
  ([platform operator #4232](https://github.com/opendatahub-io/opendatahub-operator/pull/4232),
  [Feast module operator #27](https://github.com/opendatahub-io/feast-module-operator/pull/27)).
  Release availability remains specific to the target build.

## Impact on Strategies

- Model Data Registry as a cross-component capability, not as a standalone
  runtime repository or as an ordinary Feast Feature Store deployment. The
  product/API identity is the [Data Registry repository](https://github.com/opendatahub-io/data-registry);
  the principal runtime components are `feast`, the
  [`odh-dashboard` Data Registry package](https://github.com/opendatahub-io/odh-dashboard/tree/main/packages/data-registry),
  PostgreSQL, and `kube-rbac-proxy`; the platform and Feast module operators
  form the control-plane path.
- Draw two request paths: dashboard users traverse the federated React module
  and Go BFF, while notebooks, Iceberg clients, and REST clients may call the
  protected backend directly. Backend authorization is therefore required
  even when the dashboard BFF is present.
- Keep the boundaries explicit: the registry stores metadata, locations, and
  one optional structured connection reference; PostgreSQL stores registry
  metadata; the referenced S3/MinIO or other object storage stores the
  physical data; and connection or Secret authorization is separate from
  registry metadata visibility. The registry must not be modeled as a
  credential-vending data plane.
- Treat DCH and RHOAI connections as different integration paths: DCH is
  referenced by a DataConnection UUID, while an RHOAI connection is
  represented by a Secret name. Neither reference shape means that the
  registry owns or returns the connection credentials.
- Treat the RHOAI/OpenShift project as the tenant and authorization boundary.
  The project path, Kubernetes authorization namespace, and persistence
  hierarchy must remain aligned. A registry collection is a grouping beneath
  the project, not the service namespace where the shared workload runs.
- Do not infer complete Iceberg interoperability from the presence of
  Iceberg-shaped routes or the maintained contract. State route-level support
  and client qualification separately, and mark unsupported or unverified
  operations explicitly.
- Treat historical POC manifests and temporary development images as
  background evidence only. They are not architecture-context deployment
  dependencies.

## Context

The generated architecture context already contains separate `feast.md` and
`odh-dashboard.md` documents, but it does not surface the Data Registry's
logical component boundary or its end-to-end request and control-plane flows.
The product repository, dashboard package, and Feast implementation therefore
need to be read together: the first defines the API identity and contract, the
second provides the federated UI/BFF, and the third provides the current
backend. This overlay makes that cross-component architecture discoverable
until a future regeneration incorporates the maintained Data Registry evidence.

The source baseline for this overlay includes the Data Registry technical
documentation at commit `083e368258d8444216a6a2d606a4e18324dab393`, the
current [Data Registry API contract and user documentation](https://github.com/opendatahub-io/data-registry),
the [Dashboard Data Registry package](https://github.com/opendatahub-io/odh-dashboard/tree/main/packages/data-registry),
and the cited Feast and operator changes. Claims about implementation remain
subordinate to the cited merged code and current repository state.
