#!/usr/bin/env bash
set -euo pipefail

# Run from the repository root. Keep each run's artifacts separate.
out=${1:-$(mktemp -d)}
mkdir -p "$out"
echo "Validation output: $out"
chart=stable/aurora-platform
helm package "$chart" --destination "$out" "${@:2}"
archives=("$out"/aurora-platform-*.tgz)
[[ ${#archives[@]} == 1 ]] || { echo "Use a clean output directory" >&2; exit 1; }
(cd "$out" && sha256sum aurora-platform-*.tgz > SHA256SUMS)

for fixture in config/config.yaml config/tests/*.yaml; do
  values=(--values config/config.yaml)
  if [[ $fixture != config/config.yaml ]]; then
    values+=(--values "$fixture")
  fi
  manifest="$out/$(basename "$fixture")"
  helm lint "$chart" "${values[@]}"
  helm template aurora "${archives[0]}" --namespace platform-management-system \
    "${values[@]}" --include-crds > "$manifest"
  grep -q '^kind: Application$' "$manifest"
  kubeconform -strict -summary -schema-location default \
    -schema-location https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/argoproj.io/application_v1alpha1.json \
    "$manifest"
done
