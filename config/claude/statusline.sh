#!/usr/bin/env bash
# Claude Code status line in the Cockpit palette (nvim/lua/cockpit/palette.lua):
# a lit model block that dithers into the directory, then git branch and a
# context gauge.
input=$(cat)
model=$(jq -r '.model.display_name // "claude"' <<<"$input")
dir=$(jq -r '.workspace.current_dir // .cwd // "."' <<<"$input")
branch=$(git -C "$dir" branch --show-current 2>/dev/null)
pct=$(jq -r '.context_window.used_percentage // empty' <<<"$input")

fg() { printf '\033[38;2;%d;%d;%dm' "0x${1:0:2}" "0x${1:2:2}" "0x${1:4:2}"; }
bg() { printf '\033[48;2;%d;%d;%dm' "0x${1:0:2}" "0x${1:2:2}" "0x${1:4:2}"; }
reset=$'\033[0m'
bold=$'\033[1m'
fade="▓▓▒▒░░░░"
fade_s="▓▒░"

out="$(bg d6281c)$(fg 0c0505)$bold $model $reset"
out+="$(fg d6281c)$(bg 5a0e0b)$fade_s$(fg ffc8b4) ${dir/#"$HOME"/\~} "
out+="$reset$(fg 5a0e0b)$fade$reset"
[ -n "$branch" ] && out+=" $(fg ffa23a) $branch$reset"

if [ -n "$pct" ]; then
  used=${pct%.*}
  if [ "$used" -ge 80 ]; then level=ff3d2e
  elif [ "$used" -ge 50 ]; then level=ffa23a
  else level=d4a45c
  fi
  lit=$(( (used + 5) / 10 ))
  gauge=""
  for i in 1 2 3 4 5 6 7 8 9 10; do
    if [ "$i" -le "$lit" ]; then gauge+="$(fg "$level")▰"; else gauge+="$(fg 521b17)▱"; fi
  done
  out+="  $(fg 8a3a2f)ctx $gauge $(fg "$level")$used%$reset"
fi

echo "$out"
