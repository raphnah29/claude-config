#!/usr/bin/env bash
# Claude Code status line: folder | git branch | context used | 5h usage limit + reset.
# Works on macOS and Linux. Needs jq and git.

input=$(cat)

j() { printf '%s' "$input" | jq -r "$1" 2>/dev/null; }

dir=$(j '.workspace.current_dir // .cwd // empty')
[ -z "$dir" ] && dir=$PWD
short_dir=${dir/#$HOME/\~}

branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)

# Context window: used %, and tokens left before it is full.
ctx=$(j '
  .context_window as $c
  | if $c == null then empty else
      ($c.used_percentage // null) as $p
      | ($c.context_window_size // null) as $size
      | ($c.current_usage // null) as $u
      | (if $u == null then null else
          (($u.input_tokens // 0) + ($u.cache_creation_input_tokens // 0) + ($u.cache_read_input_tokens // 0))
        end) as $used
      | (if $p != null then "ctx \($p | floor)%" else "" end)
        + (if $size != null and $used != null
           then " (\((($size - $used) / 1000) | floor)k left)" else "" end)
    end')

# Usage limit (5-hour window): used % and time until reset.
limit=$(j '
  .rate_limits.five_hour as $f
  | if $f == null then empty else
      ($f.used_percentage // $f.utilization // null) as $p
      | ($f.resets_at // null) as $r
      | (if $r == null then null
         elif ($r | type) == "number" then (if $r > 100000000000 then $r / 1000 else $r end)
         else ($r | sub("\\.[0-9]+"; "") | sub("\\+00:00$"; "Z") | try fromdateiso8601 catch null)
         end) as $reset
      | (if $reset != null then (($reset - now) | if . < 0 then 0 else . end | floor) else null end) as $s
      | "5h " + (if $p != null then "\($p | floor)%" else "?" end)
        + (if $s != null then " · reset in \($s / 3600 | floor)h\(($s % 3600) / 60 | floor | tostring | if length < 2 then "0" + . else . end)m" else "" end)
    end')

cyan=$'\033[36m'; magenta=$'\033[35m'; yellow=$'\033[33m'; green=$'\033[32m'; dim=$'\033[2m'; reset=$'\033[0m'
sep="${dim} | ${reset}"

out="${cyan}${short_dir}${reset}"
[ -n "$branch" ] && out+="${sep}${magenta} ${branch}${reset}"
[ -n "$ctx" ] && out+="${sep}${yellow}${ctx}${reset}"
[ -n "$limit" ] && out+="${sep}${green}${limit}${reset}"

printf '%s\n' "$out"
