#!/usr/bin/env bash
set -euo pipefail
MODE=$1
WATCHED_DIRS=(
  "stable/argocd-instance"
  "stable/argocd-operator"
  "stable/aurora-namespace"
  "stable/aurora-solution"
  "stable/istio-custom-responses"
  "stable/istio-ingress-gateway"
)

OUTPUT="### 🚀 Helm Chart Version Preview\n"
CHANGED=false

CHANGED_FILES=$(cat "$2")

for DIR in "${WATCHED_DIRS[@]}"; do
  if grep -q "^${DIR}/" <<< "$CHANGED_FILES"; then

    # Skip if Chart.yaml manually edited
    if grep -q "^${DIR}/Chart.yaml$" <<< "$CHANGED_FILES"; then
      OUTPUT="$OUTPUT\n- \`$DIR\`: ⏭️ skipped (Chart.yaml was edited)"
      continue
    fi

    CHART_FILE="${DIR}/Chart.yaml"

    CURRENT_VERSION=$(yq e '.version' "$CHART_FILE")
    IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT_VERSION"

    case "$DIR" in
      stable/argocd-instance)
        MINOR=$((MINOR+1))
        PATCH=0
        ;;
      *)
        PATCH=$((PATCH+1))
        ;;
    esac

    NEW_VERSION="$MAJOR.$MINOR.$PATCH"
    OUTPUT="$OUTPUT\n- \`$DIR\`: $CURRENT_VERSION → **$NEW_VERSION**"

    if [[ "$MODE" == "apply" ]]; then
      sed -i "s/^version: .*/version: $NEW_VERSION/" "$CHART_FILE"
      CHANGED=true
    fi
  fi
done

if [ "$OUTPUT" = "### 🚀 Helm Chart Version Preview\n" ]; then
  OUTPUT="$OUTPUT\n_No chart version changes detected._"
fi

echo -e "$OUTPUT"
if [[ "$MODE" == "apply" ]]; then
  echo "changed=$CHANGED" >> "$GITHUB_OUTPUT"
fi
