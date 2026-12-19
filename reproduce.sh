#!/bin/sh
# SPDX-License-Identifier: CC-BY-4.0 OR MIT
# Check the files against SHA256SUMS and, if a TeX engine is installed, rebuild supplement.pdf from
# supplement.tex and compare its text with the shipped PDF. Exits non-zero on any mismatch.
set -eu
cd "$(dirname "$0")"
command -v shasum >/dev/null 2>&1 && SUM="shasum -a 256" || SUM="sha256sum"
$SUM -c SHA256SUMS
echo "checksums: OK"
if command -v tectonic >/dev/null 2>&1; then ENGINE="tectonic"
elif command -v pdflatex >/dev/null 2>&1; then ENGINE="pdflatex -interaction=nonstopmode"
else echo "no TeX engine found: rebuild skipped (checksums verified)"; exit 0; fi
command -v pdftotext >/dev/null 2>&1 || { echo "pdftotext not found: rebuild skipped"; exit 0; }
W="${TMPDIR:-.}/rebuild.$$"; mkdir -p "$W"; trap 'rm -rf "$W"' EXIT
cp supplement.tex "$W/"
( cd "$W" && $ENGINE supplement.tex >/dev/null 2>&1 && { [ "$ENGINE" = tectonic ] || $ENGINE supplement.tex >/dev/null 2>&1; } )
pdftotext supplement.pdf - | tr -s ' \n' > "$W/a.txt"
pdftotext "$W/supplement.pdf" - | tr -s ' \n' > "$W/b.txt"
cmp -s "$W/a.txt" "$W/b.txt" || { echo "rebuilt PDF text differs from supplement.pdf"; exit 1; }
echo "rebuild: text of supplement.pdf matches"
