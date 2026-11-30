#!/bin/sh
set -eu

cd "$(dirname "$0")"
root=$(pwd)
zola=${ZOLA_BIN:-"$root/bin/zola"}
mode=${1:-all}

case "$mode" in
    all|draft|prod) ;;
    *) echo "Usage: $0 [all|draft|prod]" >&2; exit 2 ;;
esac

build_site() {
    name=$1
    url=$2
    shift 2
    echo "Building $name..."
    "$zola" "$@" --base-url "$url" --output-dir "./$name/public" --force
    if [ "${PURGE_CSS:-1}" != 0 ]; then
        (cd "$name" && "$root/node_modules/.bin/purgecss" --config "$root/purgecss.config.js" --preserve-paths)
    fi
}

if [ "$mode" != prod ]; then
    build_site draft https://draft.uwcs.co.uk --config config.draft.toml build --drafts
fi
if [ "$mode" != draft ]; then
    build_site prod https://uwcs.co.uk build
fi
