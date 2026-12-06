#!/bin/bash
set -euo pipefail
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
[[ $(uname -s) == Linux ]] || {
	echo 'Этот скрипт запускается на Linux.' >&2
	exit 1
}
(
	cd "$here"
	sha256sum -c build-kit.sha256
)
work=$(mktemp -d "${TMPDIR:-/tmp}/lightest-build.XXXXXXXX")
unzip -q "$here/release/LightestLinux-build-kit.zip" -d "$work"
bash "$work/Lightest Loader Linux/native/linux/build.sh"
for cloud in "$work/Lightest Loader Linux"/build/linux-*/'Lightest Cloud Linux - '*; do
	[[ -d $cloud ]] || continue
	mkdir -p "$here/готовые-сборки"
	destination="$here/готовые-сборки/$(basename "$cloud")-$(date -u +%Y%m%d%H%M%S)"
	cp -a "$cloud" "$destination"
	printf '\nГотовый комплект: %s\n' "$destination"
done
