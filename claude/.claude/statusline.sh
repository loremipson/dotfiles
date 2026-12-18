#!/bin/bash
# Line 1: model, folder, caffeinate state, effort level, ponytail level.
# Line 2: context bar, tokens, 5h/7d limits, cache hit rate.
# `statusline.sh coffee start|stop` is the UserPromptSubmit/Stop hook that holds caffeinate while Claude works.
input=$(cat)
j() { echo "$input" | jq -r "$1 // empty"; }
pidfile="${TMPDIR:-/tmp}/claude-coffee/$(j '.session_id').pid"

if [ "$1" = coffee ]; then
  [ "$(uname)" = Darwin ] || exit 0
  [ -f "$pidfile" ] && kill "$(cat "$pidfile")" 2>/dev/null
  rm -f "$pidfile"
  if [ "$2" = start ]; then
    mkdir -p "${pidfile%/*}"
    # Hooks run under a throwaway shell, so watch the claude ancestor: caffeinate then exits with Claude even if Stop never fires.
    p=$PPID
    while [ "$p" -gt 1 ] && [ "$(basename "$(ps -o comm= -p "$p")")" != claude ]; do p=$(ps -o ppid= -p "$p" | tr -d ' '); done
    [ "$p" -gt 1 ] || exit 0
    caffeinate -i -d -w "$p" >/dev/null 2>&1 &
    echo $! >"$pidfile"
  fi
  exit 0
fi

model=$(j '.model.display_name')
dir=$(j '.workspace.current_dir')
used=$(j '.context_window.used_percentage')
tok=$(j '.context_window.total_input_tokens')
size=$(j '.context_window.context_window_size')
five=$(j '.rate_limits.five_hour.used_percentage')
week=$(j '.rate_limits.seven_day.used_percentage')
hit=$(j '.prompt_cache.hit_ratio')
effort=$(j '.effort.level')

# green < 50, yellow < 80, red otherwise
color() { if [ "$1" -lt 50 ]; then printf '\033[32m'; elif [ "$1" -lt 80 ]; then printf '\033[33m'; else printf '\033[31m'; fi; }
R='\033[0m'
DIM='\033[2m'
k() { awk -v n="$1" 'BEGIN{ if (n>=1000000) printf "%.1fM", n/1000000; else if (n>=1000) printf "%.0fk", n/1000; else printf "%d", n }'; }

# Same glyphs and meter as the opencode status plugin; coffee is fixed at its "display" level.
if [ -f "$pidfile" ] && kill -0 "$(cat "$pidfile")" 2>/dev/null; then c="\033[32m󰛊 ▄▄▁${R}"; else c="${DIM}󰛊 ▄▄▁${R}"; fi

case "$effort" in
low) e='▄▁▁▁▁' ;;
medium) e='▄▄▁▁▁' ;;
high) e='▄▄▄▁▁' ;;
xhigh) e='▄▄▄▄▁' ;;
max) e='▄▄▄▄▄' ;;
*) e='▁▁▁▁▁' ;;
esac

# Ponytail's hooks write the live mode here; no file means off.
mode=$(head -n1 "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/.ponytail-active" 2>/dev/null | tr -d '[:space:]')
case "$mode" in
lite) meter='▄▁▁' ;;
full) meter='▄▄▁' ;;
ultra) meter='▄▄▄' ;;
*) meter='▁▁▁' ;;
esac

printf '\033[36m%s\033[0m in \033[34m%s\033[0m  %b  %b  %b\n' "${model:-Claude}" "$(basename "${dir:-$PWD}")" "$c" "${DIM}󰧑 ${e}${R}" "${DIM}󱗁 ${meter}${R}"

line=""
if [ -n "$used" ]; then
  p=$(printf '%.0f' "$used")
  f=$((p / 10)); [ "$f" -gt 10 ] && f=10
  bar=""; for i in $(seq 1 10); do [ "$i" -le "$f" ] && bar="${bar}█" || bar="${bar}░"; done
  line="$(color "$p")$bar ${p}%${R}"
  [ -n "$tok" ] && [ -n "$size" ] && line="$line $(k "$tok")/$(k "$size")"
else
  line="░░░░░░░░░░ -"
fi
for pair in "5h:$five" "7d:$week"; do
  v=${pair#*:}
  [ -n "$v" ] && { p=$(printf '%.0f' "$v"); line="$line | ${pair%%:*} $(color "$p")${p}%${R}"; }
done
[ -n "$hit" ] && line="$line | cache $(awk -v h="$hit" 'BEGIN{printf "%.0f", h*100}')%"
printf '%b\n' "$line"
