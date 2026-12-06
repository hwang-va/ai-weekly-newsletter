# ai-weekly-newsletter

A weekly AI newsletter that an agent researches, writes and publishes on its own, every Sunday. This repo is the machinery: the procedure, the editorial rules, the source list and the scripts. It is a template; it ships with no past issues.

It is also a sample: the same routine works for any weekly topic. See "Use it for another topic" below.

## What one issue is

One HTML page, read in about ten minutes, published on a static site (GitHub Pages).

- **Top section:** three to five stories, each with what happened, what happens next, and a "For us" line on what it means for the reader's own work.
- **The trend:** one short paragraph on the pattern behind the week.
- **Catch up:** for a hot topic, four to six checked links: start here, try it, go deeper, the skeptic view.
- **Also this week, Coming up, All sources.** Every item links to its source.

## How it runs

| Part | What happens | Steered by |
|---|---|---|
| **Collect** | Four `news-scout` agents search the week's sources in parallel. | `sources.md` |
| **Analyse** | The agent opens every link, picks the items, writes the page. | `PLAYBOOK.md` |
| **Publish** | The agent rebuilds the static site and pushes it live. A person shares the link. | `.claude/skills/weekly/SKILL.md` |

Run it by hand: type `/weekly` in Claude Code inside this repo.

## Layout

| Path | Role |
|---|---|
| `PLAYBOOK.md` | **The rules.** What makes the page, how it reads, what gets collected. The editor edits it. |
| `sources.md` | Where the agent looks each week, with a "Last used" column. |
| `.claude/skills/weekly/SKILL.md` | The `/weekly` procedure. Judgement rules live in the playbook, not here. |
| `.claude/agents/news-scout.md` | The research agent. Read-only; returns candidates. |
| `template/issue.html` | Layout and style for the first issue. Later issues copy the last one. |
| `weekly/index.html` | The site's front page: every issue, newest first. |
| `weekly/<issue-date>/` | One folder per issue: `collected.md` (everything found, kept or skipped, and why), `index.html`, `post.md`. |
| `scripts/build-site.mjs` | Copies the pages into the site repo. |
| `scripts/run-weekly.sh` | The unattended run, called by cron. |
| `newsletter.config.json` | Newsletter name, tagline, site URL and local path of the site repo. |
| `HANDBOOK.md` | How to build the same routine for another topic. |

## Set it up

1. Create a second, public repo for the site and turn on GitHub Pages for it. Clone it next to this one.
2. Edit `newsletter.config.json`: `siteUrl` (the Pages URL, no trailing slash) and `siteDir` (the local clone).
3. Run `/weekly` once by hand. Read the issue, correct it, and let the agent turn your corrections into playbook lines.
4. For the Sunday run, on a machine that stays on: install Claude Code, put `CLAUDE_CODE_OAUTH_TOKEN` (from `claude setup-token`) in `~/.newsletter.env`, and add the cron line shown at the top of `scripts/run-weekly.sh`.

## Rules

- **Public sources only.** Nothing internal to any company goes in.
- **Every number comes from a source the agent opened.** Secondary sources and opinion are labelled on the page.
- **The agent never posts.** It publishes the site; a person shares the link.
- **No credentials in the repo.** Tokens live in `~/.newsletter.env` on the machine that runs the job.

## Use it for another topic

Copy the repo, then change four things. `HANDBOOK.md` explains the method and the questions to settle first.

1. **`newsletter.config.json`:** set `name` and `tagline`. The page titles, the front page and the phone push all read them.
2. **`sources.md`:** replace the list with where your topic's news really appears.
3. **`.claude/skills/weekly/SKILL.md`, step 3:** replace the four clusters with your topic's four (for an investment weekly: prices and moves; earnings and filings; industry events that move prices; macro and policy). Rewrite "What counts" in `.claude/agents/news-scout.md` to match.
4. **`PLAYBOOK.md`:** rewrite the "for us" line for your reader, and replace the AI examples as your own issues teach you better ones.

For a topic that runs on numbers (markets, sports, weather), add a script that pulls them from an API before the agent writes, and take every number from that pull. See section 9 of `HANDBOOK.md`.
