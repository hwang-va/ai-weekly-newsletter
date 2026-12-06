# Weekly Topic Newsletter: Build Instructions for an Agent

You are asked to build a weekly routine that collects information on one topic and publishes a newsletter page. Follow this file. It is the method behind AI Weekly, written so it can be reused for any topic (next: an AI-sector investment newsletter).

**Reference implementation:** this repository. When this file is unclear, read how the repo does it: `README.md`, `PLAYBOOK.md`, `sources.md`, `.claude/skills/weekly/SKILL.md`, `.claude/agents/news-scout.md`, `scripts/run-weekly.sh`, `scripts/build-site.mjs` and `template/issue.html`.

## 1. Why the page exists

Readers open the page to learn what happened in their world this week and what it means for their lives. Stating facts is the floor, not the goal. Every big story answers three questions: what happened, why, and what happens next. A newsletter that reads like a filing has failed, however accurate it is.

## 2. Ask the owner first (the topic profile)

Do not build until these are answered. Ask one question at a time and write the answers into `README.md`.

| Question | AI Weekly's answer | Example: AI investment weekly |
|---|---|---|
| Who reads it, and when? | Builders on the team, Monday morning | The owner and a few investors, Sunday evening before the week opens |
| What is one issue? | One HTML page, about ten minutes | One HTML page, about ten minutes |
| What does the reader do with it? | Try a tool, change a build, answer a client | Decide what to research, hold or watch this week |
| What is the "so what" line? | "For us:" what it means for how we build | "For the portfolio:" what it means for a name or a thesis |
| Which clusters does collection split into? | Models and research; agents and dev tools; what developers talk about; fintech, market, podcasts | Prices and moves; earnings and filings; AI industry events that move prices; macro and policy |
| Where do numbers come from? | A source the agent opened | A data API (FMP), pulled by a script; never from the model, never from a news summary |
| What is off limits? | Internal or client material | Anything that reads as personal investment advice; any order or trade |
| Where is it published, who shares it? | Public GitHub Pages site; the owner posts the link in the team chat | Owner decides: public site, or private repo only |

## 3. The parts (one repo per newsletter)

| File or folder | Role | Who edits |
|---|---|---|
| `README.md` | What the newsletter is, who reads it, how it runs | Owner and agent |
| `PLAYBOOK.md` | **Judgement.** What makes the page, how it reads, what gets skipped | Owner steers; agent adds a line after each correction |
| `sources.md` | Where to look, with a "Last used" column; pruned monthly | Owner and agent |
| `.claude/skills/weekly/SKILL.md` | **Procedure only.** The steps of one run | Agent |
| `.claude/agents/<topic>-scout.md` | Research agent: read-only, returns candidates, writes no files | Agent |
| `scripts/fetch-*.mjs` (data topics) | Deterministic pull from an API into JSON or SQLite before any agent writes | Agent |
| `scripts/run-weekly.sh` | The unattended run, called by cron | Agent |
| `scripts/build-site.mjs` | Copies issue pages into the public site repo | Agent |
| `weekly/<issue-date>/` | One folder per issue: `collected.md`, `index.html`, `post.md` | Agent |
| `weekly/index.html` | Front page listing every issue, newest first | Agent |
| `weekly/logs/<date>.md` | The report of each unattended run, pushed to the repo | Script |

**The split that matters:** a rule about judgement goes in `PLAYBOOK.md`; a step goes in the skill. Keep them apart so the owner can steer without reading the procedure.

## 4. One run, step by step

1. **Dates.** Fix the window (Monday to Sunday) and the issue date. If the issue folder exists, stop; never overwrite.
2. **Read.** The playbook, the sources, and the last issue's `collected.md` and page. An item from an earlier issue returns only with real news, marked "update".
3. **Fetch data (data topics).** Run the fetch script first. Prices, percentages, dates and filings come from this pull. If the API fails, say so on the page; do not fill the gap from memory or search.
4. **Collect.** Dispatch one scout per cluster, in parallel, each with the window, its slice of `sources.md`, and a fixed return format: date, headline, primary link, what happened, the "so what" line, impact with a reason. Rejected items come back too, one line each with the reason.
5. **Verify.** Open every link that will appear on the page. A number appears only if a source you opened, or the data pull, gives it. When two sources disagree, use the primary one or drop the number. Label secondary sources and opinion on the page.
6. **Write `collected.md`.** Every candidate, kept or skipped, where it landed and why, plus "Not reached". This is how the owner audits the picking, so skipped items matter as much as kept ones. On an unattended run, list every call made without the owner.
7. **Pick and build the page.** Apply the playbook. Reuse the last issue's page as the layout: same sections, new content.
8. **Front page and post.** Add the issue to `weekly/index.html`. Write `post.md`: one short bullet per top item and the issue link, in a fenced block. Write it; never post it.
9. **Build the site, update `sources.md`, commit, push.** Both repos. If a push is rejected, rebase once and retry, then stop and report.
10. **Report.** The live link, the top items in one line each, what was not reached, and one question for the owner. Under 150 words.

## 5. What makes the page good (seed the playbook with these)

- **Top section:** three to five stories. About two thirds serve the reader's own work; one or two are the stories everyone will hear about this week.
- **Headlines are news fragments, not sentences.** About ten words: who did what, and what it does to people. The page title is the week's two or three biggest stories on one or two lines.
- **Top item:** about sixty words (what happened and why), a "Next:" line with dates, and the "so what" line. Extra numbers and quotes go to the catch-up list or the details.
- **Follow the knock-on effects.** Trace a big story into the reader's money, job, security or tools, and connect stories that cause each other. Print a causal link only when a source makes it.
- **A hot topic gets a catch-up list:** four to six checked links in order: start here, try it, go deeper, the skeptic view.
- **Chase what people are talking about,** even if it began before the window; mark it "trending". A podcast or headline that names a story is a lead to chase.
- **Reading time is measured,** at 225 words a minute, and printed as measured.
- **A quiet week gets fewer items.** Never pad.

## 6. Running it unattended

- **Runner:** cron on a server calls `scripts/run-weekly.sh`, which pulls both repos, runs `claude -p "/weekly Unattended run: the owner is not at the keyboard."` with an explicit `--allowedTools` list, writes the output to `weekly/logs/<date>.md`, and pushes the log.
- **No questions:** the skill must say that on an unattended run the agent makes every call itself, records it in `collected.md`, and ends with the report.
- **Finish completely.** The run must leave nothing for the owner to do except read and share. Anything that needs a later manual session is a design bug.
- **Headless runs have no Artifact tool.** `claude -p` on a server or a PC cannot publish claude.ai artifacts, whatever the login. Publish to a static site (a second public repo on GitHub Pages) and link to that in the post.
- **A script is parsed before its own `git pull` runs.** Pull first, then restart the script (`exec "$0"`), so each run uses the version it just pulled.
- **Signal success out of band:** a phone push (ntfy) only when a new issue is live; no push means read the log. The topic is public, so the message carries nothing private.
- **Credentials** stay out of the repo: the login token and any API key live in the server's environment or a secrets file outside the repo.

## 7. How it improves

- The owner reads the issue and corrects it in chat. Fix this week's page, and turn any correction that should hold next week into one playbook line, tagged with the week and the reason ("Week 49: the title was a 40-word sentence; too heavy").
- Ask one question in every report: "What is the first thing you would change?"
- Monthly: prune sources that put nothing on the page; re-read the playbook for rules that contradict each other.

## 8. Mistakes already made (do not repeat)

| Week | Mistake | Rule that fixed it |
|---|---|---|
| W39 | A strict date window missed a tool everyone was talking about | Catch what is hot, mark it "trending" |
| W42 | Top items of 150 to 200 words | About 60 words plus the "so what" line |
| W43 | A scout rejected a big story as "off topic" | The playbook names edge cases that count |
| W49 | Big stories buried under cautious quotes; a market crash missed because no scout covered that market | Write for curiosity and impact; each cluster's scope is checked against the week's loudest headlines |
| W49 | Two news copies gave two percentages for one move | Numbers from one primary source or the data pull |
| W49 | The unattended run left a manual publish step | The run finishes completely; link the public site |

## 9. Extra rules for an investment newsletter

- **Numbers from the tool.** Every price, return, ratio and date comes from the FMP pull (or Alpaca, or SQLite). The model writes words around the numbers; it never supplies one.
- **Research, not advice.** The page says what happened, what is priced in, what to watch and what would change the view. It never says buy or sell, and carries a one-line "not investment advice" footer.
- **The agent proposes, the owner decides.** No run places, plans or sizes an order.
- **The "so what" line ties to a name or a thesis** in the owner's universe (the owner's watchlist file), or the item does not go on the page.
- **Decide public or private before the first issue.** A public investment page carries more risk than a public news page.

## 10. Definition of done for the build

1. The owner's answers to section 2 are in `README.md`.
2. One issue was produced by hand with `/weekly` and corrected by the owner at least once, with the corrections in `PLAYBOOK.md`.
3. One unattended run finished with a live page, a ready post, a pushed log and no manual step left.
4. The scheduled job is written down where the owner will find it: what it does, when, and how to turn it off.
