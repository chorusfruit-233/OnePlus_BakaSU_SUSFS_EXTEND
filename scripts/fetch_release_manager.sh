#!/usr/bin/env bash
# Print only a verified phone APK path for the kernel's exact upstream commit.
set -euo pipefail

repo=$1
commit=$2
version=$3
destination=$4
[[ "$commit" =~ ^[0-9a-f]{40}$ && "$version" =~ ^[0-9]+$ ]]
case "$repo" in
  Baka-SU/BakaSU)
    suffix="_${version}-arm64-v8a-release.apk"
    artifact=Manager-release
    ;;
  tiann/KernelSU)
    suffix="_${version}-release.apk"
    artifact=manager
    ;;
  *) exit 1 ;;
esac

work=$(mktemp -d "$destination/manager.XXXXXXXX")
release=$(gh api "repos/$repo/releases?per_page=100" | jq -r --arg suffix "$suffix" '
  first(.[] | select(.draft == false) | .tag_name as $tag |
        .assets[] | select(.name | endswith($suffix)) |
        [$tag, .name, .digest, .browser_download_url] | @tsv) // empty')
if [[ -n "$release" ]]; then
  IFS=$'\t' read -r tag name digest url <<< "$release"
  [[ "$name" =~ ^[A-Za-z0-9._-]+\.apk$ ]]
  [[ "$(gh api "repos/$repo/commits/$tag" --jq .sha)" == "$commit" ]]
  apk="$work/$name"
  curl --proto '=https' --fail --location --silent --show-error --retry 3 --max-time 120 "$url" -o "$apk"
  [[ "sha256:$(sha256sum "$apk" | cut -d' ' -f1)" == "$digest" ]]
else
  # Development commits may only have an upstream Build Manager artifact.
  run=$(gh api "repos/$repo/actions/workflows/build-manager.yml/runs?head_sha=$commit&event=push&status=success" \
    --jq '.workflow_runs[0].id // empty')
  [[ "$run" =~ ^[0-9]+$ ]]
  gh run download "$run" --repo "$repo" --name "$artifact" --dir "$work" >&2
  shopt -s nullglob
  files=("$work"/*"$suffix")
  [[ ${#files[@]} == 1 ]]
  apk=${files[0]}
fi

unzip -tqq "$apk" AndroidManifest.xml >&2
printf '%s\n' "$apk"
