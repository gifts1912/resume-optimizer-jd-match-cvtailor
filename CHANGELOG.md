# Changelog

## 0.1.27 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.26 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.25 - 2026-12-30

- Wait for the local panel link on cold starts and show a fallback when it is unavailable.

## 0.1.24 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.23 (2026-12-29)

- Preserve complete duties and their source quotes in job descriptions that mix responsibilities and requirements.

## 0.1.22 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.21 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.20 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.19 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.18 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.17 (2026-12-24)

- In DeepSeek Harness, when a conversation reaches the paid step, the payment page now opens beside the chat on that same piece of work, and the answer ends with the price and a link to it. Before, the answer only named a command to run.
- When the free edits are used, the answer ends with a link to finish the résumé; after paying, the work goes on from there.

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.14 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.13 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.12 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.11 (2026-12-22)

- Free use no longer runs out: matching every requirement, the gaps and the evidence table are unlimited, and each resume and job gets 3 free edits, shown before and after. More edits and exporting to Word need Pro. The page and every tool say how many free edits are left.
- The built-in example is free throughout, including confirming verdicts, removing edits and the export.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.10 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Word resumes: text inside text boxes, tables and links is now edited like any other text. Most resume templates are laid out in text boxes, which used to be skipped. Text boxes are read in the order you see on the page, so each section keeps its own content.
- PDF resumes: two-column layouts are read left column first and then right, dates aligned to the right no longer count as a column, and words split at a line end are joined.
- Job descriptions: many more ways of writing section titles are recognised, in Chinese and English. Benefits and company introductions no longer turn into requirements, and a degree and a number of years in one line become two items.
- Skills: about 2,500 more technical terms and their other spellings are recognised (from the MIT-licensed MIND Tech Ontology).
- Degrees are compared by level: a master's degree satisfies "bachelor's or above". English words match across plural and tense.
- Privacy: many more ways of writing personal data are masked before anything reaches your model: rare Chinese surnames, minority names (X·Y), English names such as O'Brien or “Smith, Jane”, referees and contacts, full-width and oddly spaced phone numbers, international numbers, passport numbers, birthdays without a label, personal domains.
- Privacy: resume file names and folders (often “name-job-phone.docx”) no longer appear in anything the model gets back, including errors and the list of recent comparisons.
- Panel: “See the text your model gets” shows the masked resume and job description. Detection is rule-based and cannot catch everything, so you can check before your model starts.
- Edits are checked for more kinds of invented facts: 三成, 翻倍, 十余人, “zero downtime”, well-known companies, degrees, awards, job titles and rankings. The same figure written another way (30% and 三成, 12,000,000 and 1200 万, doubled and 100%) is accepted.
- English resumes get English placeholders (“[To add: …]”), English file names and English messages throughout.
- Panel: edits are shown word by word like tracked changes, an edit can be copied with one click, buttons show progress and cannot be pressed twice, a file opened in DeepSeek Harness is already selected, and the panel fits a very narrow sidebar and the dark theme.
- Fixed: after choosing a file in the workspace, a file uploaded later was ignored.
- Fixed: a damaged file, or a picture renamed to .pdf, was reported as "PDF is not supported". The message now says what is wrong and what to do.
- Fixed: times in the list of recent comparisons, in the evidence table and on tracked changes were in UTC. They are now your local time.
- Saved comparisons can only be read by your own user account on this computer.

## 0.1.9 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.8 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.7 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.6 (2026-12-19)

- DeepSeek Harness: the npm package now names its source repository, which the in-app plugin market needs to list it.
- DeepSeek Harness: copying from the panel works, and the welcome strip no longer covers other plugins' strips or the chat box.
- Buying: the buy button and price stay in view in a narrow panel, and you can pay by card inside the panel.
- A notice appears when a newer version is available.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the CVTailor panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, CVTailor no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 jobs, without sign-in. One use is one resume matched with one job description; the same pair within two hours is the same use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `cvtailor install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `cvtailor serve <folder>` uses that folder, and a missing folder is reported instead of ignored.

## 0.1.1 (2026-12-14)

- Pro is now a subscription: ¥3.9 / month in mainland China or $19.9 / year elsewhere, with a 7-day free trial for new subscribers. Cancel any time. Earlier one-time purchases remain valid forever. The trial without an account is gone.
- Migrate Official MCP Registry namespace to `com.zhiyuanv/cvtailor` and mirror public repo on GitLab.

## 0.1.0

- First public release. Resume optimizer and JD match: compare your resume with a job description line by line, show the proof for each requirement or mark it missing, and suggest edits that never invent experience, as tracked changes in your Word file.
