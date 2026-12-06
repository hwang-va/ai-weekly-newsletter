#!/bin/bash
# Runs /weekly unattended. Call it from cron, for example every Sunday at noon:
#   CRON_TZ=America/New_York
#   0 12 * * 0 /path/to/ai-weekly-newsletter/scripts/run-weekly.sh
# Secrets stay out of the repo. Put them in ~/.newsletter.env (cron does not read ~/.bashrc):
#   export CLAUDE_CODE_OAUTH_TOKEN=...   # from `claude setup-token`
#   export NTFY_TOPIC=...                # optional: ntfy.sh topic for a phone push when an issue is live
[ -f ~/.newsletter.env ] && . ~/.newsletter.env
repo="$(cd "$(dirname "$0")/.." && pwd)"
cd "$repo" || exit 1
site="$(node -p "require('./newsletter.config.json').siteDir.replace(/^~/, require('os').homedir())")"
url="$(node -p "require('./newsletter.config.json').siteUrl")"
name="$(node -p "require('./newsletter.config.json').name")"

# Pull first, then restart, so this run uses the script it just pulled.
if [ -z "$NEWSLETTER_PULLED" ]; then
  git pull -q --rebase; git -C "$site" pull -q --rebase
  NEWSLETTER_PULLED=1 exec "$0" "$@"
fi

log="$repo/weekly/logs/$(date +%F).md"
mkdir -p "$repo/weekly/logs"
before=$(git -C "$site" rev-parse origin/main 2>/dev/null)
claude -p "/weekly Unattended run: the editor is not at the keyboard." \
  --allowedTools "Read,Write,Edit,Glob,Grep,Bash,WebSearch,WebFetch,Agent,Skill" < /dev/null > "$log" 2>&1

git -C "$site" fetch -q
if [ "$(git -C "$site" rev-parse origin/main)" != "$before" ]; then
  [ -n "$NTFY_TOPIC" ] && curl -s -o /dev/null -H "Title: $name" \
    -d "Done: $(git -C "$site" log -1 --format=%s origin/main) is live: $url" "https://ntfy.sh/$NTFY_TOPIC"
else
  echo "NO ISSUE PUBLISHED: nothing new reached the site." >> "$log"
fi

# Push the log so the run can be audited from any machine. The log is public if this repo is.
git add -f "$log" && git commit -q -m "Weekly run log $(date +%F)" && { git push -q || { git pull -q --rebase && git push -q; }; }
