# Playbook

How the agent makes the weekly AI newsletter. The editor edits this file to steer; the agent follows it.

## Part 0: why the page exists (from W49)

- **Curiosity and impact, not the record.** Readers open the page to learn what happened in the world and what it means for their lives. Stating the facts is the floor, not the goal. Each big story answers three questions: what happened, why, and what happens next.
- **Headlines tell the story and its stakes, in news style.** Short fragments, not sentences: about 10 words for a top item ("Jensen Huang grilled in Congress; Nvidia can't file, shares −7.8%"). The page title is the week's two or three biggest stories as fragments on one or two lines ("AI finds cracks in encryption · Bitcoin −17% · Jensen grilled"). A cautious quote never stands in for the headline; quotes back the story up inside the body. (Week 49: the editor found the 40-word sentence title too heavy.)
- **Follow the knock-on effects.** Trace a big story into readers' lives (money, jobs, security, the tools they use) and connect stories that cause each other (AI finds weaknesses in encryption → Bitcoin slumps; Jensen grilled in Congress → Nvidia and AI stocks fall). A causal link goes on the page only when a source makes it.
- **Chase the leads people are talking about.** The market scout checks crypto markets and congressional hearings. A podcast episode title that names a story is a lead to chase, not a reason to skip.
- (Week 49: the cryptography break and Jensen Huang's grilling were on the page but buried under hedged quotes; the Bitcoin slump was missed entirely.)

## Part 3: the page

- One HTML page, one to two screens. Shared as a link in the team chat, read Monday morning.
- **Top section:** 3 to 5 headlines, each with one line on what it means for the reader's team. Headlines scan in 30 seconds; the top section with its lines reads in about three minutes. Fewer in a quiet week; never pad to reach five.
- **Top item length (from W42):** each top item is about 60 words of body (two or three sentences, the two or three facts that matter) plus a "for us" line of about 25 words. Numbers, flags and quotes beyond that go to the catch-up list or "Also this week". (Week 42: the editor found 150-to-200-word top items too long.)
- **Debate and new features earn top slots.** A live argument about a lab's choices (a podcast segment, a Hacker News thread) can share a top item with the primary story it argues about, labelled as opinion. A new Claude, OpenAI or Copilot product feature that readers will use themselves is a headline item, not a detail. (Week 41: Claude Dashboards and the All-In Claude constitution debate went in at the editor's request; the Korean bank hacks moved down.)
- **AI-found security bugs count (from W43).** A vulnerability in widely used software found or exploited with AI models (Wiz's PHP RCE with Gemini 4 Argon and GPT-5.6 Sol) is a security item for the page even when the software itself is not AI. (Week 43: the scout rejected it as "not AI"; the editor asked for it.)
- **Top section mix:** about two thirds technical (new ways to build, model and agent capabilities, research), plus one or two big headline items everyone will hear about, such as a major consumer launch or an AI incident in the news. (Week 39: Meta's Muse belonged in the top, not in the details.)
- **The trend:** one short paragraph on the pattern behind the week.
- **Details:** one line per item plus a link. The whole page, catch-ups included, reads in about ten minutes.
- **Reading times on the page are measured, not promised:** count the words at about 225 a minute and write what the page actually takes.
- **Readers are implicit.** Items that go together sit together (builders, product, leadership), but the page never labels them. A reader group with nothing this week gets nothing.
- Every item links to its source, so readers can go deeper without searching.
- **Look (from W40):** start from W40's `index.html`. Each top item and detail carries a source logo tile with the source's name and date, and top items add a topic pill (Agents, Models, Dev tools, Fintech, Security). Catch-ups get a logo tile in the heading and an icon on each reading step. Brand logos are inline SVG from Simple Icons; a source without one gets a plain icon or a letter tile. The deck line carries no byline: it starts "The headlines take 30 seconds".

## Part 2: the analysis

- **Lean technical for now.** The first readers are tech-savvy builders. Favour new ways to build software, new model and agent capabilities, and research that builders can use. Market and business news gets fewer slots.
- **Each issue carries at least one developer deep item:** something a builder can try this week, with a link to the docs or the repo.
- **A hot topic gets a catch-up list** so readers never need to search or ask a chatbot. Four to six links, each with one line on what you get and how long it takes, in this order: start here, try it, go deeper, the skeptic view. Every link opened and checked before it goes in.

## Part 1: the collection

- **Catch what is hot, not only what is new.** Include a topic that developers are talking about this week even if it launched earlier. Mark it "trending" with its launch date. (Week 39 missed Jev, launched Sep 15, because of a strict date window.)
- **Search where developers talk:** docs, repos, papers and dev blogs, not only vendor news.
