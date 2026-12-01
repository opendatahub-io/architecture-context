---
id: "0034"
title: OpenClaw Enterprise Tech Preview installs via Helm; the operator and DSC module path is dropped
status: active
created: 2026-11-30
affects:
  - platform
release:
  - "3.7"
provenance:
  - https://github.com/red-hat-data-services/openclaw-enterprise
  - https://redhat.atlassian.net/browse/RHAISTRAT-2963
  - https://redhat.atlassian.net/browse/RHAIRFE-3677
  - https://redhat.atlassian.net/browse/RHAI-19461
  - https://issues.redhat.com/browse/RHOAIENG-94473
  - https://issues.redhat.com/browse/RHOAIENG-94467
  - https://github.com/opendatahub-io/architecture-context/issues/98
author: mpk
superseded_by: null
---

## Fact

OpenClaw Enterprise (OCE) is the agent control plane that manages OpenClaw agents -- the deployment-tier recipes documented in opendatahub-io/agentic-starter-kits -- in OpenShell sandboxes. OCE is a standalone service (HTTP API, worker, PostgreSQL state), not a Kubernetes operator.

For the RHOAI 3.7 Tech Preview, the OCE delivery workgroup selected a Helm-based install from Red Hat-built images. The previously proposed `openclaw-enterprise-operator` (root and module layers) and the rhods-operator `DataScienceCluster` component integration are dropped. This follows the OpenShell 3.6 Tech Preview delivery decision (RHOAIENG-94473 and RHOAIENG-94467, closed Won't Do for the operator paths): a separately installed TP under the RHOAI/RHAIE entitlement, with pinned Helm charts, and no OLM package or DSC toggle.

OCE images build through Konflux (RHAI-19461). PostgreSQL is a documented administrator-managed prerequisite in the downstream install guide.

## Impact on Strategies

- Strategies for OCE on RHOAI must specify Helm as the install method, not an operator or DataScienceCluster component.
- The install path renders SecurityContextConstraints, NetworkPolicies, and DNS configuration from the chart, with pre-install preflight checks (including a clear failure on a missing PostgreSQL prerequisite) instead of DataScienceCluster status conditions.
- Because OCE installs standalone and is not a DataScienceCluster component, overlay 0008's platform-CR surfacing requirement (written for DSC components) does not apply: a missing PostgreSQL is reported by the installer preflight at install time, and a PostgreSQL lost after install is surfaced by OCE's own readiness and health reporting, not by a DSC or DSCI condition.
- Disconnected installs use image digest overrides and oc-mirror.
- Upgrades between Tech Preview drops use `helm upgrade` plus embedded migration jobs.
- No OCE CRD, ClusterServiceVersion, OLM package, or DataScienceCluster component is in Tech Preview scope.

## Context

The OCE delivery workgroup confirmed standalone Helm as the Tech Preview install method in November 2026; the decision and its evidence are recorded in RHAISTRAT-2963. The downstream install guide lives at `deploy/rhoai` in red-hat-data-services/openclaw-enterprise. OCE has no component architecture file in this repository yet; onboarding is tracked in https://github.com/opendatahub-io/architecture-context/issues/98.
