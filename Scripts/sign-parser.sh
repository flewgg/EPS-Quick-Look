#!/bin/sh
set -eu

parser="$SCRIPT_INPUT_FILE_0"
for arch in arm64 x86_64; do
    if ! /usr/bin/lipo "$parser" -verify_arch "$arch"; then
        echo "error: Ghostscript is missing $arch. Run Scripts/build-parser.sh to rebuild it." >&2
        exit 1
    fi
done

if [ "${CODE_SIGNING_ALLOWED:-NO}" = YES ]; then
    /usr/bin/codesign --force --sign "${EXPANDED_CODE_SIGN_IDENTITY:--}" --options runtime "$parser"
fi
: > "$DERIVED_FILE_DIR/SignGhostscriptParser.stamp"
