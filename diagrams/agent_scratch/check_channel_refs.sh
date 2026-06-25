#!/usr/bin/env bash
# Verifies all 9-element/9-channel references are removed and counts are internally consistent.
# Usage: bash diagrams/agent_scratch/check_channel_refs.sh [target_path]
# Default target: working/ and diagrams/ (skips .git). Exit 1 if any forbidden hit remains.
set -uo pipefail
TARGET="${1:-working diagrams}"

# Unicode-aware: ASCII 9 or 'nine', any hyphen/dash/plus/slash/space, then element(s)/channel(s)/ch/antenna(s)
PAT='(\b9|nine)[[:space:]]*[-‐‑‒–—−+/]?[[:space:]]*(element|elements|channel|channels|ch|antenna|antennas)'
PLUS='\b9[[:space:]]*\+'

echo "== Forbidden 9-element / 9-channel hits =="
HITS=$(grep -RInI --exclude-dir=.git --exclude-dir=agent_scratch -Ei "$PAT|$PLUS" $TARGET 2>/dev/null)
if [ -n "$HITS" ]; then echo "$HITS"; STATUS=1; else echo "  (clean — none found)"; STATUS=0; fi

echo
echo "== Context: surviving channel/element counts (should be self-consistent, e.g. 5 vs 7) =="
grep -RInI --exclude-dir=.git --exclude-dir=agent_scratch -Ei '[0-9]+[[:space:]]*[-–]?[[:space:]]*\+?[[:space:]]*(channel|element|antenna)|(seven|five|eight|nine)[[:space:]]*[-–]?[[:space:]]*(channel|element|antenna)' $TARGET 2>/dev/null \
  | grep -vE '\[[0-9]+\]' || echo "  (none)"

echo
echo "== Reminder: also inspect diagrams visually — count plotted antenna nodes != 9 =="
echo "== For .drawio, save UNCOMPRESSED (Extras > Edit Diagram / disable compression) so labels are grep-visible =="
exit $STATUS
