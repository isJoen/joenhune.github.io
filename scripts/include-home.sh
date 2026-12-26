#!/usr/bin/env bash
# joen.site belongs to this Pages project. The independent tour keeps its
# original origin so saved layouts and the extension remain available.
set -euo pipefail
cd "$(dirname "$0")/.."
dest=docs/.vitepress/dist/home
if [[ -n ${TOUR_SOURCE:-} ]]; then
  src=$TOUR_SOURCE
elif [[ ${GITHUB_ACTIONS:-} == true ]]; then
  tmp=$(mktemp -d)
  trap 'rm -rf -- "$tmp"' EXIT
  src=$tmp/tour
  git clone --depth 1 --single-branch --branch main --no-tags \
    https://github.com/isJoen/home.git "$src"
  echo "Including isJoen/home at $(git -C "$src" rev-parse HEAD)"
else
  # Local homepage development needs no network access.
  exit 0
fi

[[ -f docs/.vitepress/dist/index.html && ! -e $dest ]]
mkdir -p "$dest/scale"
copy_file() {
  [[ -f "$1" && -s "$1" && ! -L "$1" ]] || { echo "Missing or invalid release file: $1" >&2; exit 1; }
  cp -- "$1" "$2"
}

# Copy only the launchers, content-addressed bundles (including previous
# ones for cached launchers) and the downloadable extension.
for route in . scale; do
  dir="$src/$route"
  [[ -d $dir && ! -L $dir ]]
  copy_file "$dir/index.html" "$dest/$route/"
  bundle=$(grep -oE 'view-[a-f0-9]{14}\.bin' "$dir/index.html")
  [[ $bundle =~ ^view-[a-f0-9]{14}\.bin$ ]]
  for file in "$dir"/view-*.bin; do
    [[ ${file##*/} =~ ^view-[a-f0-9]{14}\.bin$ ]]
    copy_file "$file" "$dest/$route/"
  done
  test -s "$dest/$route/$bundle"
done
for file in "$src"/guangqi-shop-*.zip; do
  [[ ${file##*/} =~ ^guangqi-shop-[0-9]+(\.[0-9]+)*\.zip$ ]]
  copy_file "$file" "$dest/"
done
