#!/bin/sh
# Minimal analyzer: a text scan that needs no Lean. It proves nothing.
#   ./scan.sh [files...]   default: *.lean here
# Exit 1 if any file has sorry/admit/axiom. UNLABELLED counts theorems
# without a status label ([toy], [by construction], [proved], [prelim]).
set -u
[ $# -gt 0 ] || { cd "$(dirname "$0")"; set -- *.lean; }
fmt='%-18s %5s %4s %4s %5s %10s  %s\n'
printf "$fmt" FILE LINES THM DEF SORRY UNLABELLED IMPORTS
tt=0; ts=0; tu=0
for f in "$@"; do
  t=$(grep -cE '^(theorem|lemma) ' "$f")
  s=$(grep -cE '\b(sorry|admit)\b|^axiom ' "$f")
  l=$(grep -cE '\[(toy|by construction|proved|prelim)[];]' "$f")
  u=$((t - l)); [ "$u" -lt 0 ] && u=0
  tt=$((tt + t)); ts=$((ts + s)); tu=$((tu + u))
  printf "$fmt" "$(basename "$f")" "$(wc -l < "$f" | tr -d ' ')" "$t" \
    "$(grep -cE '^(def|abbrev|structure|inductive) ' "$f")" "$s" "$u" \
    "$(grep -E '^import ' "$f" | sed 's/^import //' | tr '\n' ' ')"
done
printf "$fmt" TOTAL "" "$tt" "" "$ts" "$tu" "text scan only, nothing compiled"
[ "$ts" -eq 0 ]
