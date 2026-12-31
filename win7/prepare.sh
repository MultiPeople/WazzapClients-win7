#!/bin/sh
# Turns a checkout of the original WazzapClients into the Windows 7 one:
#
#   sh win7/prepare.sh <checkout>
#
# It builds third_party (patches/apply.sh), adds what Gio needs on Windows 7
# (gio.patch) and has the app update from this repository's releases, signed
# with this repository's key. It fails rather than leave something out.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
cd "$1"

sh patches/apply.sh
patch -p1 -d third_party/gio < "$here/gio.patch"

repo=MultiPeople/WazzapClients-win7
key=$(tr -d '\r\n' < "$here/update-key.pub")
f=internal/update/update.go
sed -e "s|^const Repo = \".*\"|const Repo = \"$repo\"|" \
	-e "s|^var publicKey = mustKey(\".*\")|var publicKey = mustKey(\"$key\")|" "$f" > "$f.new"
mv "$f.new" "$f"
grep -qxF "const Repo = \"$repo\"" "$f" && grep -qxF "var publicKey = mustKey(\"$key\")" "$f" || {
	echo "prepare.sh: $f no longer has Repo or publicKey where they were" >&2
	exit 1
}
echo "ready for Windows 7, updating from $repo"
