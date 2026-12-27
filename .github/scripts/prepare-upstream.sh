#!/usr/bin/env bash
# Resolve moving dependencies once, before the kernel job starts.
set -euo pipefail
dest=$1
root_type=$2
root_sha=$3
case "$root_type" in
  BakaSU) root_repo=Baka-SU/BakaSU ;;
  KSU) root_repo=tiann/KernelSU ;;
  *) exit 1 ;;
esac
[[ "$root_sha" =~ ^[a-f0-9]{40}$ ]]
mkdir -p "$dest"

fetch() {
  curl --proto '=https' -fsSL --connect-timeout 30 --max-time 180 --retry 4 --retry-all-errors "$1" -o "$2"
}

resolve_main() {
  local sha
  sha=$(git ls-remote --exit-code "https://github.com/$1.git" refs/heads/main | cut -f1)
  [[ "$sha" =~ ^[a-f0-9]{40}$ ]] || return 1
  echo "$sha"
}

patches_sha=$(resolve_main WildKernels/kernel_patches)
bbg_sha=$(resolve_main vc-teahouse/Baseband-guard)
fetch "https://codeload.github.com/WildKernels/kernel_patches/tar.gz/$patches_sha" "$dest/kernel_patches-$patches_sha.tar.gz"
tar -tzf "$dest/kernel_patches-$patches_sha.tar.gz" >/dev/null
fetch "https://raw.githubusercontent.com/$root_repo/$root_sha/kernel/setup.sh" "$dest/root-setup.sh"
fetch "https://raw.githubusercontent.com/vc-teahouse/Baseband-guard/$bbg_sha/setup.sh" "$dest/bbg-setup.sh"
for script in "$dest/root-setup.sh" "$dest/bbg-setup.sh"; do
  grep -q '^#!' "$script"
  bash -n "$script"
done
printf 'Root %s %s\nkernel_patches %s\nBaseband-guard %s\n' "$root_repo" "$root_sha" "$patches_sha" "$bbg_sha"
printf 'patches_sha=%s\nbbg_sha=%s\n' "$patches_sha" "$bbg_sha" >> "$GITHUB_OUTPUT"
