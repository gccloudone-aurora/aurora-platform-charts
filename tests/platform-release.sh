#!/usr/bin/env bash
# Exercise release guards without publishing or changing the working tree.
set -euo pipefail
root=$PWD
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/stable"
cp -R stable/aurora-platform "$work/stable/"
cd "$work"
git init -q
git -c user.name=test -c user.email=test@example.org commit -q --allow-empty -m baseline
git tag aurora-platform-1.2.9
check="$root/scripts/check-platform-release.py"

reject() {
  reason=$1
  shift
  if "$check" "$@" 2>error; then
    echo "Unexpectedly accepted $*" >&2
    exit 1
  fi
  grep -F "$reason" error
}

chart=stable/aurora-platform
release() {
  version=$1
  sed -i "s/^version: .*/version: $version/" "$chart/Chart.yaml"
  echo "## $version - 2026-12-30" > CHANGELOG.md
  reject "Include a PR link" "$version-rc.1" .
  echo 'Fix [example](https://github.com/example/repo/pull/1)' >> CHANGELOG.md
  helm package "$chart" --version "$version-rc.1"
  helm package "$chart"
  "$check" "$version-rc.1" . "aurora-platform-$version-rc.1.tgz" "aurora-platform-$version.tgz"
  echo drift >> "$chart/README.md"
  helm package "$chart"
  reject "Candidate payload drift" "$version-rc.1" . "aurora-platform-$version-rc.1.tgz" "aurora-platform-$version.tgz"
  git tag "aurora-platform-$version"
  reject "Version must be newer" "$version-rc.1" .
}

reject "Expected X.Y.Z" 1.2.10-rc.01 .
release 1.2.10
release 1.2.11
sed -i 's/^version: .*/version: 1.2.8/' "$chart/Chart.yaml"
reject "Version must be newer" 1.2.8-rc.1 .
