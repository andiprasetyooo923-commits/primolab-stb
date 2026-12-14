#!/bin/sh
DIR="/opt/primolab"
TMP="$(mktemp)" || exit 1

base64 -d "$DIR/encoded/verify.b64" > "$TMP" || {
    rm -f "$TMP"
    exit 1
}

sh "$TMP" "$@"
STATUS=$?
rm -f "$TMP"
exit "$STATUS"
