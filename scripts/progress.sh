#!/usr/bin/env bash
# Prints checkbox completion per week from docs/plan/week-*.md
set -euo pipefail
cd "$(dirname "$0")/.."
total_done=0
total_all=0
for f in docs/plan/week-*.md; do
  done_n=$(grep -c '^- \[[xX]\]' "$f" || true)
  open_n=$(grep -c '^- \[ \]' "$f" || true)
  all=$((done_n + open_n))
  total_done=$((total_done + done_n))
  total_all=$((total_all + all))
  title=$(head -1 "$f" | sed 's/^# //')
  pct=0
  if [ "$all" -gt 0 ]; then pct=$((done_n * 100 / all)); fi
  bar_len=$((pct / 5))
  bar=$(printf '%*s' "$bar_len" '' | tr ' ' '#')
  printf '%-52s %2d/%-2d %3d%% %s\n' "$title" "$done_n" "$all" "$pct" "$bar"
done
pct=0
if [ "$total_all" -gt 0 ]; then pct=$((total_done * 100 / total_all)); fi
printf '\nOverall: %d/%d (%d%%)\n' "$total_done" "$total_all" "$pct"
