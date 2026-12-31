#!/bin/sh

if [ $# -ne 1 ]; then
    echo "usage: $0 <file>" >&2
    exit 2
fi

if [ -d "$1" ] || [ ! -r "$1" ]; then
    echo "$1: not a readable file" >&2
    exit 2
fi

status=0
for name in Context Decision; do
    if ! grep -qx "## $name[[:space:]]*" <"$1"; then
        echo "$1: missing \"## $name\" heading" >&2
        status=1
    fi
done
exit $status
