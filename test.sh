#!/bin/sh
# Tests for the green-checks one-liner entry. Exits non-zero on any failure.
set -eu
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

# 1. Single line, no trailing newline, non-empty.
[ -s line.txt ] || fail "line.txt is empty"
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt must be a single line with no newline"
[ "$(printf '%s' "$(cat line.txt)" | wc -l)" -eq 0 ] || fail "line.txt contains a newline"

# 2. Character limit: <= 200 chars (safe cap; the description gives no number).
# Count Unicode code points with python3: wc -m counts bytes under a POSIX locale.
CHARS=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
echo "chars: $CHARS"
[ "$CHARS" -le 200 ] || fail "line is $CHARS chars, over the 200-char cap"
[ "$CHARS" -ge 1 ] || fail "line is empty"

# 3. main.ts: two runs byte-identical, entry.txt matches line.txt.
TMP1=$(mktemp -d)
TMP2=$(mktemp -d)
trap 'rm -rf "$TMP1" "$TMP2"' EXIT INT TERM
MAKEFUN_OUTPUT_DIR="$TMP1" node main.ts
MAKEFUN_OUTPUT_DIR="$TMP2" node main.ts
cmp -s "$TMP1/entry.txt" "$TMP2/entry.txt" || fail "two runs of main.ts differ"
cmp -s "$TMP1/entry.txt" line.txt || fail "entry.txt does not match line.txt"

# 4. No personal information in the entry files.
# (No emails, phone numbers, wallet addresses, or ID/passport details.)
# NOTE: test.sh itself is excluded — it contains the search patterns.
if grep -Ei -e '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' \
            -e '\b1[0-9]{10}\b' \
            -e '4iZ6qYBZ' \
            -e 'seed phrase' \
            -e 'passport' \
            line.txt main.ts BRIEF.md README.md; then
  fail "possible personal information found"
fi

echo "PASS: single line, $CHARS chars (<=200), deterministic, entry matches line, no personal info"
