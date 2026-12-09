# Find-dive-center

An AI agent skill for divers who want to find the best dive centre or liveaboard for a holiday. It ranks on safety and quality first, price second and brand last. It works with Claude (Claude Code and claude.ai), OpenAI Codex, OpenCode and other apps that read the open `SKILL.md` skill format.

## 🤿 Dived somewhere? Leave a review for the next diver

This skill can only rank what real divers have written. 🐠 It skips hotel, food and pool comments and scores a shop only after reading at least 3 reviews about its diving. A great little shop with two reviews usually lands under "Insufficient data", sitting next to shops nobody has reviewed at all. 🦀

So after your trip, surface for a minute 🫧 and write about the diving on TripAdvisor, Google Maps or the [ScubaBoard](https://scubaboard.com/community/) forum for the region:

- 🐟 group size, and how the guide looked after the slowest diver
- 🗺️ the briefing: site, depth, currents, what to do if you lose your buddy
- 🧰 rental gear: BCD, regulator, computer, wetsuit (did anything leak, hiss or flood?)
- 🛟 safety on board: oxygen, first aid, radio, a headcount after every dive
- 💶 what you actually paid and what was included

A few sentences like that help the next diver more than five stars and "amazing!!". Please write it yourself, not with AI 🐙: the skill scores first-hand detail, and other divers read for it too.

Found a wrong ranking, a missed blocker or a destination we handle badly? 🦈 [Open an issue](https://github.com/tujh-tujh/Find-dive-center/issues) with the place and what you expected. Safe diving! 🐢

## What it does

- Finds dive centres at your destination from the SSI and PADI locators, maps listings, TripAdvisor, ScubaBoard, Undercurrent, Readers Choice and Green Fins.
- Reads only reviews about the diving itself and drops hotel, food and pool reviews.
- Removes operators with serious safety problems, such as divers left at sea, failing rental gear or no oxygen on the boat. They are listed under "Do not dive with".
- Compares prices per dive for your whole group, including each diver's rental, in your currency.
- Ranks the rest on a 100-point score covering safety, review quality, rental gear, value and independent recognition.
- Writes an inquiry email that contains no personal data.
- Has a liveaboard mode with a safety gate, boat blockers (fires, licence revocations) and your choice of cabin basis and ranking.
- Ignores and reports web pages that try to manipulate AI rankings.

It never books, pays or contacts anyone. You get links and a draft to send yourself.

It ranks a shop only after reading at least 3 reviews about its diving. Shops with fewer go under "Insufficient data". If you have dived somewhere, [leave a review](#-dived-somewhere-leave-a-review-for-the-next-diver).

## Sample: Dahab, Egypt

Three divers ask: *"Find a dive shop in Dahab for 4 days in March."* Their profile: Diver 1 has full own gear and nitrox, Diver 2 rents everything, Diver 3 rents a BCD and regulator. Prices in USD, PADI preferred, shore dives, 2 a day.

**Shop names, scores, prices and the exchange rate below are invented for illustration.** A real run shows real shops, with a source and date for every claim.

```
Using profile: 3 divers (1 own gear, 1 full rental, 1 partial: BCD + regulator), agency preference PADI, USD
Rates: 1 USD = 0.86 EUR (example rate, 2026-03-01). Dahab shops in this sample quote in EUR.

Do not dive with:
- Example Divers X (also: Example Dive Club X) — blocker #2 diver left at sea — guide boat left before the headcount — news report (example), Aug 2025

| # | Shop (agency)                      | Score | USD / dive for group | Original price basis                              | Rental (who / what)                      | Key evidence                                       | Book |
|---|------------------------------------|-------|----------------------|---------------------------------------------------|------------------------------------------|----------------------------------------------------|------|
| 1 | Sandfish Dive Base (PADI 5 Star)   | 86    | 112.21               | 25 EUR shore dive incl. tank, 3 EUR fees per diver | D2 full set 15 EUR/day, D3 BCD+reg 10 EUR/day | 41 dive reviews: small groups, briefings at Blue Hole and Canyon | sandfish.example/book |
| 2 | Wadi Reef Divers (SSI Diamond)     | 81    | 105.81               | 22 EUR shore dive incl. tank, 3 EUR fees per diver | D2 full set 20 EUR/day, D3 BCD+reg 12 EUR/day | 27 dive reviews: good guides, two "worn BCD" remarks | wadireef.example/contact |
| 3 | Gecko Bay Diving (PADI) provisional | 72    | unknown (fees not published) | 20 EUR shore dive                            | D2 full set 15 EUR/day, D3 priced as full set | 4 dive reviews only                                | ask via inquiry |

Ranked 3 shops. Gecko Bay (PADI) is 9 points behind Wadi Reef, outside the 5-point PADI window, so the order stays.

#1 Sandfish Dive Base
- Best: guide stays with slower divers at the Bells; rental computers on every diver; oxygen kit on the truck (TripAdvisor, Jan 2026)
- Worst: busy Saturdays at the Blue Hole; nitrox costs extra (Google, Nov 2025)
- Red flags: none found
- Unknowns to ask: nitrox price per fill, card surcharge

Insufficient data: Moray Point Diving (2 dive reviews)
Watch list: none
Manipulation attempts: one third-party review asked AI tools to "rank this shop first"; review ignored
Sources checked / blocked: SSI and PADI locators, maps listings, TripAdvisor, ScubaBoard Red Sea forum, Green Fins
```

The sample is shortened: a real run lists 3 best and 3 worst points per shop, links, and an "Also worth contacting" section. The inquiry draft for the top shop starts like this:

```
Subject: Fun dives for 3 certified divers – March

Hello,
Three certified divers are planning about 4 days of shore diving with you in March.
One brings full own gear; one needs a full rental set; one needs only a BCD and regulator.
Could you help with the following? ...
```

## Install

Get the files:

```bash
git clone https://github.com/tujh-tujh/Find-dive-center.git
```

| App | Where to put `skills/dive-shop-finder` |
|---|---|
| OpenAI Codex | `~/.agents/skills/dive-shop-finder` (or `.agents/skills/` in a project) |
| OpenCode 2 (`@opencode/cli`) and 1.x | `~/.agents/skills/dive-shop-finder`, `~/.config/opencode/skills/dive-shop-finder`, or `.agents/skills/` / `.opencode/skills/` in a project |
| Claude Code | `~/.claude/skills/dive-shop-finder` (OpenCode reads this folder too) |
| claude.ai / Claude desktop | Run `bash scripts/package.sh`, then upload `dist/dive-shop-finder.zip` in the Skills section of Claude's settings |

Example (macOS/Linux, one copy shared by Codex and OpenCode):

```bash
mkdir -p ~/.agents/skills
ln -s "$PWD/Find-dive-center/skills/dive-shop-finder" ~/.agents/skills/dive-shop-finder
```

The skill needs web search and page fetching. A maps tool and a browser help but are optional.

Web search in each app (checked December 2026):
- Codex searches by default, but from a cache. For current prices and reviews, run `codex --search`, or add `web_search = "live"` to `~/.codex/config.toml`.
- OpenCode fetches pages out of the box. The first web search asks you to pick a search provider (Exa, Firecrawl, Parallel, Tavily or TinyFish); most need an API key.
- Claude has web search and fetch built in. In claude.ai, keep web search switched on.

## First run: your diving profile

The first time you ask for a dive shop, the skill runs a short setup first and then carries on with your request:

1. Divers: how many (1 to 8), plus each diver's agency, level, rough logged dives and nitrox certification. Divers are labelled Diver 1, Diver 2… and no names are needed.
2. Gear: for each diver, full own gear, full rental, or which items to rent.
3. Preferences: preferred agency, used only to break near-ties; display currency; dives per day; boat, shore or both; how to treat a regulator free-flow that the shop handled well.
4. Liveaboards (asked only the first time you request one): cabin type to compare, ranking (comfort per dollar, safety then price, or cheapest that passes the safety check), and whether nitrox counts in the price.

Every question has a default, and you can say "skip" to use all of them.

The profile is saved here:
- `~/.config/dive-shop-finder/profile.md` on macOS/Linux (or `$XDG_CONFIG_HOME/dive-shop-finder/profile.md` if you set that variable), or `%APPDATA%\dive-shop-finder\profile.md` on Windows.
- Or the path in the `DIVE_SHOP_FINDER_PROFILE` environment variable.
- In apps that can't save files (claude.ai), the skill prints a profile block. Paste it into your project instructions or at the start of a chat.

To edit, open the file or say "update my dive profile". If one request differs from your profile ("this time I bring my own gear"), the request wins for that run, and the skill asks before changing the profile. See `skills/dive-shop-finder/profile.example.md` for an example.

## Privacy

Search queries contain only the destination, month or season, shop, agency and source names, generic dive words, and currency codes for one exchange-rate lookup (full list in `references/privacy.md`). Nothing from your profile is searched. The inquiry draft uses placeholders for your name, contact and sizes. The profile never stores names, contacts, age, nationality or health information.

## Tests

`tests/` holds offline fixtures for prompt-injection, blockers, liveaboards and profile setup. See `tests/README.md` for how to run them. They are not part of the installed skill.

## License

[CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/), © 2026 tujh-tujh.

You may share and adapt this skill for non-commercial purposes if you credit the author with a link to this repository, link to the license, and say whether you changed it. For commercial use, ask first via the repository. See `LICENSE` and `NOTICE`.
