#!/usr/bin/env bash
input=$(cat)

model=$(jq -r '.model.display_name // "?"' <<<"$input")
cost=$(jq -r '.cost.total_cost_usd // 0' <<<"$input")
effort=$(jq -r '.effort.level? // empty' <<<"$input")
[ -z "$effort" ] && effort=$(jq -r '.effortLevel // empty' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/settings.json" 2>/dev/null)
ctx_used=$(jq -r '.context_window.used_percentage // empty' <<<"$input")

five_hour=$(jq -r '.rate_limits.five_hour.used_percentage // empty' <<<"$input")
seven_day=$(jq -r '.rate_limits.seven_day.used_percentage // empty' <<<"$input")
five_hour_reset=$(jq -r '.rate_limits.five_hour.resets_at // empty' <<<"$input")
seven_day_reset=$(jq -r '.rate_limits.seven_day.resets_at // empty' <<<"$input")

format_remaining() {
  local resets_at=$1
  [ -z "$resets_at" ] && return
  local remaining=$(( ${resets_at%.*} - $(date +%s) ))
  [ "$remaining" -lt 0 ] && remaining=0
  local days=$(( remaining / 86400 ))
  local hours=$(( remaining % 86400 / 3600 ))
  local minutes=$(( remaining % 3600 / 60 ))
  if [ "$days" -gt 0 ]; then
    printf ' \033[2m(%dd%dh)\033[0m' "$days" "$hours"
  elif [ "$hours" -gt 0 ]; then
    printf ' \033[2m(%dh%02dm)\033[0m' "$hours" "$minutes"
  else
    printf ' \033[2m(%dm)\033[0m' "$minutes"
  fi
}

format_limit() {
  local label=$1 value=$2 resets_at=$3
  [ -z "$value" ] && return
  local pct color=32
  pct=$(printf '%.0f' "$value")
  [ "$pct" -ge 50 ] && color=33
  [ "$pct" -ge 80 ] && color=31
  printf ' \033[2m|\033[0m %s \033[%sm%s%%\033[0m%s' "$label" "$color" "$pct" "$(format_remaining "$resets_at")"
}

limits="$(format_limit 5h "$five_hour" "$five_hour_reset")$(format_limit 7d "$seven_day" "$seven_day_reset")"

ctx=""
if [ -n "$ctx_used" ]; then
  pct=$(printf '%.0f' "$ctx_used")
  color=32
  [ "$pct" -ge 50 ] && color=33
  [ "$pct" -ge 80 ] && color=31
  ctx=$(printf ' \033[2m|\033[0m ctx \033[%sm%s%%\033[0m' "$color" "$pct")
fi

out=$(printf '\033[36m%s\033[0m' "$model")
[ -n "$effort" ] && out+=$(printf ' \033[2m(%s)\033[0m' "$effort")
out+="$ctx$limits"
out+=$(printf ' \033[2m|\033[0m $%.2f' "$cost")

printf '%s\n' "$out"
