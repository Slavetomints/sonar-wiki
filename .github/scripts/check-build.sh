#!/usr/bin/env bash
# Opens an issue when Steam has a different public build of the game than the wiki.
# Needs gh with GH_TOKEN. STEAMCMD is the path to Valve's steamcmd.sh.
set -euo pipefail
app=4096830
wiki=$(sed -n 's/^game_build: *"\([0-9]*\)".*/\1/p' _config.yml)
[ -n "$wiki" ] || { echo "no game_build in _config.yml"; exit 1; }

# Prints "<build id> <time updated>" of the public branch, or nothing.
from_valve() {
  "$STEAMCMD" +login anonymous +app_info_update 1 +app_info_print "$app" +quit 2>/dev/null | tr -d '\r' |
    awk '/^[[:space:]]*"branches"/ { b = 1 }
         b && /^[[:space:]]*"public"[[:space:]]*$/ { p = 1 }
         p && $1 == "\"buildid\"" { gsub(/"/, "", $2); id = $2 }
         p && $1 == "\"timeupdated\"" { gsub(/"/, "", $2); t = $2 }
         p && /}/ { exit }
         END { if (id != "") print id, t }' || true
}
from_backup() {
  curl -sf -m 30 "https://api.steamcmd.net/v1/info/$app" |
    jq -r --arg a "$app" '.data[$a].depots.branches.public | select(.buildid) | "\(.buildid) \(.timeupdated)"' || true
}

live=""; src=""
for _ in 1 2 3; do
  live=$(from_valve); src=steamcmd
  if [[ $live =~ ^[0-9]+ ]]; then break; fi
  sleep "${WAIT:-10}"
done
if ! [[ $live =~ ^[0-9]+ ]]; then live=$(from_backup); src=api.steamcmd.net; fi
[[ $live =~ ^[0-9]+\ ?[0-9]*$ ]] || { echo "could not read the build number from Steam"; exit 1; }
read -r build time <<< "$live"
echo "Steam: $build (from $src). Wiki: $wiki."
if [ "$build" = "$wiki" ]; then exit 0; fi

title="New game build $build"
if gh issue list --state all --limit 500 --json title -q '.[].title' | grep -qxF "$title"; then
  echo "already has an issue"; exit 0
fi
when=unknown
if [ -n "$time" ]; then when=$(date -u -d "@$time" '+%-d %B %Y, %H:%M UTC'); fi
gh issue create --title "$title" --body "Steam has build **$build**. The wiki is on **$wiki**.

Released: $when
[Patch notes](https://store.steampowered.com/news/app/$app) and [SteamDB](https://steamdb.info/app/$app/patchnotes/)

- [ ] Copy the new game files out of the install
- [ ] Extract the data and rebuild the wiki's data files
- [ ] Look through what changed and fix the text on affected pages
- [ ] Set \`game_build\` in \`_config.yml\` to \`$build\`"
