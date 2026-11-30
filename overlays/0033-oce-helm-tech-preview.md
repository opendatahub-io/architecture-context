---
id: "0033"
title: OpenClaw Enterprise Tech Preview installs via Helm; the operator and DSC module path is dropped
status: active
created: 2026-11-30
affects:
  - platform
  - openclaw-enterprise
release:
  - "3.7"
provenance:
  - https://github.com/red-hat-data-services/openclaw-enterprise
  - https://redhat.atlassian.net/browse/RHAISTRAT-2963
  - https://redhat.atlassian.net/browse/RHAIRFE-3677
author: mpk
---

## Fact

OpenClaw Enterprise (OCE) is the agent control plane that manages OpenClaw
agents — the deployment-tier recipes documented in `agentic-starter-kits` —
in OpenShell sandboxes. OCE is a standalone service (HTTP API, worker,
PostgreSQL state), not a Kubernetes operator.

For the RHOAI 3.7 Tech Preview, the OCE delivery workgroup selected a
Helm-based install from Red Hat-built images. The previously proposed
`openclaw-enterprise-operator` (root and module layers) and the
rhods-operator `DataScienceCluster` component integration are dropped. This
follows the OpenShell 3.6 Tech Preview precedent recorded in overlay 0015:
a separately installed TP under the RHOAI/RHAIE entitlement, with pinned
Helm charts, and no OLM package or DSC toggle.

OCE images build through Konflux (RHAI-19461); the controller and runtime
push checks are currently failing and are blocking work. PostgreSQL is a
documented administrator-managed prerequisite — overlay 0008 forbids
auto-installing external operator dependencies.

## Impact on Strategies

Strategies for OCE on RHOAI must specify Helm as the install method:
chart-rendered SecurityContextConstraints, NetworkPolicies, and DNS
configuration; pre-install preflight checks (including a clear failure on a
missing PostgreSQL prerequisite) instead of DataScienceCluster status
conditions; image digest overrides for mirrored registries and oc-mirror
for disconnected installation; and `helm upgrade` plus embedded migration
jobs for upgrades between TP drops. No OCE CRD, ClusterServiceVersion, OLM
package, or DataScienceCluster component is in scope for the Tech Preview.

## Context

Delivery workgroup decision (November 2026) confirmed standalone Helm for
the TP. Engineering assessment: "Delivering OpenClaw Enterprise as a
Technology Preview on Red Hat OpenShift AI" (2026-11-24),
gist.github.com/atheo89/7b5726246d3b05348e3b6dbdbf954094. The downstream
install guide lives at `deploy/rhoai` in red-hat-data-services/openclaw-enterprise.
OCE has no component architecture file in this repository yet; onboarding
it is tracked as a separate issue.
