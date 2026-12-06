---
name: weekly
description: "Trigger: /weekly, or the editor asks for this week's newsletter, the weekly issue, or the Monday briefing. Outcome: new week folder with collected.md, index.html and post.md, the public site rebuilt and pushed live."
argument-hint: "[optional: week to cover, or topics to include]"
---

# weekly

Goal: One issue of the newsletter: the page busy readers open Monday morning instead of searching or asking a chatbot.
Target: `weekly/<issue-date>/` in this repo.
Scope: Collect, pick, build, rebuild the site, push both repos. The editor shares the link; the agent never posts.
Output: Live issue link plus a short report to the editor.

## Who steers what

- `PLAYBOOK.md`: what makes the page, what gets skipped, how "for us" lines read. Read it fresh every run; the editor edits it between issues.
- `sources.md`: where to look. Update its "Last used" column at the end of the run.
- `newsletter.config.json`: the newsletter's `name` and `tagline`, the site URL (`siteUrl`) and the local path of the site repo (`siteDir`). Wherever this file says `<name>`, use the `name` from there.
- This file: the procedure only. A judgement rule belongs in the playbook, not here.

## Steps

1. **Dates.** Window: Monday through Sunday of the current ISO week if today is a Sunday (the scheduled run fires Sunday noon), otherwise of the week just ended. Issue date: the Monday after the window. Folder: `weekly/<issue-date>/`. Issue number: count of existing issue folders plus one. If the folder exists, stop and tell the editor rather than overwriting.
   **Unattended run** (the prompt says so): no one can answer questions. Make every call yourself, note it in `collected.md` and the report, and end with the report instead of a question.
2. **Read.** `PLAYBOOK.md`, `sources.md`, the last issue's `collected.md` and `index.html`. An item already on a past page returns only with real news, marked as an update.
3. **Collect.** Dispatch four `news-scout` agents in one message, one per cluster, each given the window, its slice of `sources.md`, and the return format below:
   - Models and research: labs, open weights, papers.
   - Agents and dev tools: changelogs, MCP, coding agents, agent runtimes, and the Security section of `sources.md`.
   - What developers are talking about: Hacker News, GitHub Trending, daily digests, podcasts. This scout catches topics that launched earlier but are hot now.
   - Market, policy, and the week's podcast episodes, including crypto markets and congressional hearings.
   Add any topic the editor named in the arguments to the matching scout.
4. **Return format per candidate:** source date; launch date if trending; headline under 12 words; primary link; what happened in one or two sentences, facts only; one "for us" line; main reader (builders, product, leadership); impact with a reason. For a hot topic, also four to six catch-up links in playbook order. Rejected items come back too, one line each with the reason.
5. **Verify.** Open every link that will appear on the page. Numbers come only from a source you opened; if two sources disagree, use the primary one or drop the number. A secondary source (recap, news report of a report) stays labelled as such on the page.
6. **Write `collected.md`.** Every candidate, kept or skipped, grouped by cluster: date, item, link, where it landed (Top, Catch up, Detail, Ahead, Skipped), and why. End with "Not reached": sources the scouts could not get to. This is how the editor audits the picking, so skipped items matter as much as kept ones.
7. **Pick and build `index.html`.** Apply the playbook. Use the last issue's `index.html` as the layout and style: same sections, same tokens, new content. For the first issue, start from `template/issue.html`. Title `<name> W<nn>`. Public sources only.
8. **Front page.** Add the issue to the top of `weekly/index.html`: move the Latest badge to it, list its top headlines, and link it to `<siteUrl>/<issue-date>/`.
9. **Write the post.** `post.md` in the issue folder, in a fenced block so it copies clean: the line `<name> W<nn> is out.`, one bullet per top item of about five words (three to ten), `Headlines 30 seconds, everything <n> minutes:` (the measured reading time) with the issue URL, and a last line `All issues: <siteUrl>/`. Write it, never post it.
10. **Rebuild the site.** Run `node scripts/build-site.mjs`. Commit in the site repo with the message `<name> W<nn>`.
11. **Update `sources.md`.** Set "Last used" to `W<nn>` for each source that put something on the page.
12. **Push.** In this repo: `git add -A`, commit `<name> W<nn>`, `git push`. Then push the site repo; this puts the issue live. If a push is rejected, `git pull --rebase` once and retry; if it still fails, stop and say so in the report.
13. **Report.** The live issue link; whether both pushes went through; that `post.md` is ready to paste; the top items in one line each; what was not reached; one question, usually "What's the first thing you'd change?" Under 150 words.

The run finishes with nothing left for the editor to do except read and share. Headless runs (`claude -p`) have no Artifact tool, so the public site is the published issue.

## When the editor corrects the issue

A correction that should hold next week ("lean more technical", "we missed this launch") becomes a line in `PLAYBOOK.md`, tagged with the week, and you say so in one line. Fix this week's page too, rebuild the site, and push.
