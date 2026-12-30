# Testing and releasing aurora-platform

Release the parent chart together with `aurora-core`, `aurora-app` and
`aurora-mgmt`. Changes to these subcharts ship under the parent version.
The [platform workflow](../.github/workflows/release-platform.yaml) publishes
packages. Operators control deployment through the environment repositories.

| Stage | Target | Jumpbox | Version |
| --- | --- | --- | --- |
| Pre-release test | `mgmt-dev` only | `mgmt-dev` or `prod` | Exact candidate |
| Optional pre-production check after publication | `mgmt-dev` again | `mgmt-dev` or `prod` | Published stable version |
| Fleet rollout | All remaining clusters through `mgmt-prod` | `prod` | Same published stable version |

Aurora's `mgmt-dev` runs the Aurora charts and manages no other clusters.
It exercises management components locally. Verify cross-cluster behavior
during rollout.

## Before enabling releases

- Require the `helm-render` status check on `main` and `release/*`. Protect
  these branches with PR review and restrict writes to `gh-pages`.
- Configure required reviewers for the GitHub environment `platform-production`,
  prevent self-review and limit deployment branches to `main`. **Configure
  this before the first promotion.** Naming an environment in a workflow
  alone does not require approval.
- Confirm Actions can push to `gh-pages` and publish releases. Allow the
  candidate Helm repository in the Argo CD project for `mgmt-dev` only.
  The candidate index and archives live under `candidates/` on `gh-pages`.
  Keep the tested archive and its source record available through promotion.

## 1. Test a change independently

Use the Helm and kubeconform versions pinned in the
[validation workflow](../.github/workflows/render-validate-helm.yaml).
Run from the repository root with network access to the validation schemas.

```bash
scripts/validate-platform.sh
```

The script prints a fresh output directory. Review the manifests for the
changed components. The [CI fixture](../config/config.yaml) contains
placeholders. Use actual sandbox settings for deployment.

For concurrent deployment tests, reserve a separate disposable cluster per
PR. Controllers and cluster-scoped resources can interfere across namespaces.
Use the archive from the PR's `aurora-platform-<SHA>` artifact or a local
build of that exact commit. Verify the tested SHA in the workflow run, which
can be the PR merge commit. From the extracted artifact directory, set
`SANDBOX_CONTEXT` and `SANDBOX_VALUES` to the dedicated context and values file.

```bash
sha256sum --check SHA256SUMS
kubectl --context "$SANDBOX_CONTEXT" cluster-info
helm upgrade --install aurora ./aurora-platform-*.tgz \
  --kube-context "$SANDBOX_CONTEXT" --namespace platform-management-system \
  --create-namespace --values "$SANDBOX_VALUES"
```

Use a sandbox with the required CRDs and Argo CD controllers and ensure
its Applications target only sandbox resources. Check the affected workloads,
record the SHA, digest, values revision, cluster and result on the PR, then
destroy the disposable cluster. A Helm uninstall alone can leave resources.

## 2. Cut a candidate

1. Open a release PR. Set the next unused stable version in the parent
   [Chart.yaml](../stable/aurora-platform/Chart.yaml). Collect PR release
   notes in [CHANGELOG.md](../CHANGELOG.md) under `## X.Y.Z - YYYY-MM-DD`
   with links to the contributing PRs. Run `scripts/run-helm-docs.sh` and
   `scripts/generate-readme.sh` and commit the generated changes.
2. After review and merge, copy the full merge SHA. Run **Release aurora-platform**
   from `main` with stage `candidate`, that source SHA and a candidate such
   as `0.0.380-rc.1` for stable `0.0.380`. Leave promotion fields blank.
   Record the run link and SHA-256 from its summary. Use a new RC number
   for each retry that changes the chart.
3. Verify the exact candidate is available. Set `RC` to the chosen version.
   Compare the downloaded digest with the summary before deployment.

```bash
helm repo add aurora-candidates https://raw.githubusercontent.com/gccloudone-aurora/aurora-platform-charts/gh-pages/candidates
helm repo update aurora-candidates
helm pull aurora-candidates/aurora-platform --version "$RC"
sha256sum "aurora-platform-$RC.tgz"
```

## 3. Validate on mgmt-dev

Coordinate use of the shared cluster. Through either jumpbox in the table,
confirm the Argo CD instance and target are for `mgmt-dev`. Save the current
source URL, version and settings revision for recovery.

Find the cluster's `config.yaml` through the active Git generator in the
[platform ApplicationSet](../stable/aurora-platform/charts/aurora-mgmt/templates/argo-foundation/platform-project.yaml).
Its `version` supplies `spec.source.targetRevision` for `platform-<cluster>`.
Use the candidate Helm repository URL above and the exact RC version.
The ApplicationSet's `template.source.repoURL` can affect every generated
Application. Verify the change is scoped to `mgmt-dev` before merging.
If the source is shared, isolate the dev generator first. Leave namespace,
raw and component pins unchanged unless the release explicitly changes them.

Review the environment diff and live Argo CD sync windows. After reconciliation,
verify the selected revision and check sync and health for the platform
Application and affected children. Exercise the changed feature, inspect
errors and check for unexpected resource removals. On failure, stop and
follow recovery below.

On success, add a comment to the release PR with the environment commit,
checks, results and the following line, replacing all three placeholders.
Copy the comment permalink for promotion.

```text
mgmt-dev PASS <X.Y.Z-rc.N> <40-character-source-SHA> <64-character-archive-SHA256>
```

## 4. Promote and optionally repeat the check

Run **Release aurora-platform** from `main` with stage `promote`, the same
`source` and `candidate`, the candidate's `tested_digest` and the comment
permalink as `evidence`. The workflow checks the comment, source record,
archive digest and unpacked files. Only the parent chart version may differ.
Reviewers should verify who performed the test, the results and the stable
digest in the run summary before approving `platform-production`.

Verify the release tag `aurora-platform-X.Y.Z` points to the selected SHA.
Set `VERSION` to the published stable version. Refresh the [stable Helm repository](../README.md#1-add-the-chart-repository)
and compare the downloaded stable digest with the promotion summary.

```bash
helm repo update aurora
helm pull aurora/aurora-platform --version "$VERSION"
sha256sum "aurora-platform-$VERSION.tgz"
```

Restore the stable repository on `mgmt-dev`. For pre-production validation,
set the cluster pin to the published stable version and repeat
the checks above. Otherwise restore the previous working pin. Record the
result separately and halt rollout if the stable check fails.

## 5. Roll out through mgmt-prod

Connect via the `prod` jumpbox to `mgmt-prod`. Confirm the remaining clusters
and save their previous pins. Update their environment configurations to the
verified stable version. Check the live project sync windows before merging.
Monitor reconciliation through `mgmt-prod` and repeat the health and feature
checks for each target. Record which clusters reached the release on the PR.

## Recovery and hotfixes

Pause further rollout on failure. Through the same management route, revert
the affected environment changes to the previous working source, pins and
settings. Verify reconciliation and component recovery. Check for leftover
resources because the platform Application template disables automatic pruning.

For a hotfix, create a protected `release/X.Y.Z` branch from the affected
production tag. Open a PR against that branch with only the fix, a patch
version newer than all published stable versions, regenerated docs and a
dated changelog entry. Run the same sandbox checks. Dispatch both workflow
stages from `main` with the reviewed release branch merge SHA as `source`.
After rollout, bring the fix and changelog back to `main` and reconcile any
pending release version. Retest any candidate whose source changes.

Before first production use, rehearse a normal release and a hotfix in a
test repository and nonproduction clusters. Include a broken template,
duplicate version, failed dev check and a rollback. The local
`tests/platform-release.sh` covers version and archive checks only.
