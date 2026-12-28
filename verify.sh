#!/bin/sh
# Verify a VODKA Continued release archive against the project's SHA256SUMS.txt.
# Compares the SHA-256 hash of a downloaded archive with the entry for that file
# in SHA256SUMS.txt from the same official release page (GTA Hub or CodeFloe).
# Downloads nothing, extracts nothing, and never disables any security tool.
#
# Usage:   ./verify.sh <archive> [SHA256SUMS.txt]
# Example: ./verify.sh vodka-continued-linux-x86_64.tar.gz
#
# Exit codes: 0 = match, 1 = mismatch, 2 = usage error, missing file, or no entry.

set -u

fail() {
    # $1 = message, $2 = exit code
    printf 'FAIL: %s\n' "$1" >&2
    exit "$2"
}

[ $# -ge 1 ] && [ $# -le 2 ] || fail "Usage: $0 <archive> [SHA256SUMS.txt]" 2

archive=$1
sums=${2:-$(dirname -- "$archive")/SHA256SUMS.txt}

[ -f "$archive" ] || fail "Archive not found: $archive" 2
[ -f "$sums" ] || fail "Checksum file not found: $sums. Download it from the same release page as the archive." 2

archive_name=$(basename -- "$archive")

# Find the line whose filename (basename only) matches the archive.
# Accepts "<hash>  <name>" and binary-mode "<hash> *<name>"; tolerates CRLF and "./" prefixes.
expected=$(awk -v name="$archive_name" '
    NF >= 2 {
        hash = $1
        if (length(hash) != 64 || hash !~ /^[0-9A-Fa-f]+$/) next
        line = $0
        sub(/^[ \t]*[^ \t]+[ \t]+/, "", line)   # drop hash and separator
        sub(/^\*/, "", line)                     # drop binary-mode marker
        sub(/[ \t\r]+$/, "", line)               # drop trailing whitespace / CR
        n = split(line, parts, "/")
        if (tolower(parts[n]) == tolower(name)) {
            print toupper(hash)
            exit
        }
    }' "$sums")

[ -n "$expected" ] || fail "No entry for '$archive_name' in $sums. Make sure both files come from the same release page." 2

if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum -- "$archive" | awk '{ print toupper($1) }')
elif command -v shasum >/dev/null 2>&1; then
    actual=$(shasum -a 256 -- "$archive" | awk '{ print toupper($1) }')
else
    fail "Need sha256sum (Linux) or shasum (macOS) on PATH." 2
fi

printf 'Archive:  %s\nExpected: %s\nActual:   %s\n' "$archive_name" "$expected" "$actual"

if [ "$actual" = "$expected" ]; then
    printf 'OK: SHA-256 matches. Safe to extract.\n'
    exit 0
fi

fail "SHA-256 MISMATCH. Delete this archive and download again from GTA Hub or CodeFloe. Do not extract it, and do not disable antivirus or SmartScreen to run it." 1
