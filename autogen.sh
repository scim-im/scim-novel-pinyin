#!/bin/sh
# Generate the build system from a git checkout, then run configure from the
# current directory unless NOCONFIGURE is set.
set -e
srcdir=$(dirname "$0")
(cd "$srcdir" && autoreconf --force --install --verbose)
if [ -z "$NOCONFIGURE" ]; then
    exec "$srcdir/configure" "$@"
fi
