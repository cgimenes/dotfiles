#!/usr/bin/env bash
input=$(cat)

model=$(jq -r '.model.display_name // "?"' <<<"$input")
cost=$(jq -r '.cost.total_cost_usd // 0' <<<"$input")
effort=$(jq -r '.effort.level? // empty' <<<"$input")
[ -z "$effort" ] && effort=$(jq -r '.effortLevel // empty' ~/.claude/settings.json 2>/dev/null)
ctx_used=$(jq -r '.context_window.used_percentage // empty' <<<"$input")

five_hour=$(jq -r '.rate_limits.five_hour.used_percentage // empty' <<<"$input")
seven_day=$(jq -r '.rate_limits.seven_day.used_percentage // empty' <<<"$input")

format_limit() {
  local label=$1 value=$2
  [ -z "$value" ] && return
  local pct color=32
  pct=$(printf '%.0f' "$value")
  [ "$pct" -ge 50 ] && color=33
  [ "$pct" -ge 80 ] && color=31
  printf ' \033[2m|\033[0m %s \033[%sm%s%%\033[0m' "$label" "$color" "$pct"
}

limits="$(format_limit 5h "$five_hour")$(format_limit 7d "$seven_day")"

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
