#!/bin/bash
# hide_ios_names.sh <library.a>...   Joins the objects of a static library into one, in which hidden names (SDL's and hidapi's)
# are local: the app may carry another SDL, or GMHID's hidapi. Called while the xcframework is made (tools/mac/patch_ios_min.pl).
set -e -o pipefail
for lib in "$@"; do
  T=$(mktemp -d); parts=()
  for arch in $(lipo -archs "$lib"); do
    mkdir "$T/$arch"
    lipo "$lib" -thin "$arch" -output "$T/$arch.a" 2>/dev/null || cp "$lib" "$T/$arch.a"
    # 2 = iOS, 7 = its simulator; the oldest system and the SDK as they were
    V=($(otool -l "$T/$arch.a" | awk '/LC_BUILD_VERSION/ {on=1} on && /platform/ {p=$2} on && /minos/ {m=$2} on && /sdk/ {print p, m, $2; exit}' || true))
    # -r leaves hidden names out of the list of global ones; -all_load: every object, not only those that are asked for
    xcrun ld -r -arch "$arch" -platform_version "${V[0]}" "${V[1]}" "${V[2]}" -all_load "$T/$arch.a" -o "$T/$arch/gmsdlgamepad.o"
    parts+=("$T/$arch/gmsdlgamepad.o")
  done
  xcrun libtool -static -o "$T/all.a" "${parts[@]}"
  mv "$T/all.a" "$lib"
  rm -rf "$T"
done
