# Find-dive-center

An AI agent skill for divers who want to find the best dive centre or liveaboard for a holiday. It puts **safety and quality first, price second and brand last**. It works with Claude (Claude Code and claude.ai), OpenAI Codex, OpenCode and other apps that read the open `SKILL.md` skill format.

## What it does

- Finds dive centres at your destination from the SSI and PADI locators, maps listings, TripAdvisor, ScubaBoard, Undercurrent, Readers Choice and Green Fins.
- Reads only reviews about the diving itself and drops hotel, food and pool reviews.
- Removes operators with serious safety problems, such as divers left at sea, failing rental gear or no oxygen on the boat. They are listed under **Do not dive with**.
- Compares prices **per dive for your whole group**, including each diver's rental, in your currency.
- Ranks the rest on a 100-point score covering safety, review quality, rental gear, value and independent recognition.
- Writes an inquiry email that contains **no personal data**.
- Has a liveaboard mode with a safety gate, boat blockers (fires, licence revocations) and your choice of cabin basis and ranking.
- Ignores and reports web pages that try to manipulate AI rankings.

It never books, pays or contacts anyone. You get links and a draft to send yourself.

Sample output (fictional):

```
Using profile: 3 divers (1 own gear, 1 full rental, 1 BCD + regulator), agency preference PADI, EUR
Do not dive with: Wave Riders (also: WaveRiders Diving Club) — blocker #2 divers left at sea — news, Jul 2026
| # | Shop (agency)            | Score | EUR / dive for group | Rental (who / what)       | Book |
| 1 | Reef Garden (PADI 5★)    | 84    | 142                  | D2 full set, D3 BCD+reg   | …    |
```

## Install

Get the files:

```bash
git clone https://github.com/tujh-tujh/Find-dive-center.git
```

| App | Where to put `skills/dive-shop-finder` |
|---|---|
| **OpenAI Codex** | `~/.agents/skills/dive-shop-finder` (or `.agents/skills/` in a project). Restart Codex. |
| **OpenCode** | `~/.agents/skills/dive-shop-finder` or `~/.config/opencode/skills/dive-shop-finder` |
| **Claude Code** | `~/.claude/skills/dive-shop-finder` (OpenCode reads this folder too) |
| **claude.ai / Claude desktop** | Run `bash scripts/package.sh`, then upload `dist/dive-shop-finder.zip` in the Skills section of Claude's settings |

Example (macOS/Linux, one copy shared by Codex and OpenCode):

```bash
mkdir -p ~/.agents/skills
ln -s "$PWD/Find-dive-center/skills/dive-shop-finder" ~/.agents/skills/dive-shop-finder
```

The skill needs **web search** and **page fetching** in your app. A maps/places tool and a browser are optional extras.

## First run: your diving profile

The first time you ask for a dive shop, the skill runs a short setup first and then carries on with your request:

1. **Divers:** how many (1–8), plus each diver's agency, level, rough logged dives and nitrox certification. Divers are labelled Diver 1, Diver 2… and no names are needed.
2. **Gear:** for each diver, full own gear, full rental, or which items to rent.
3. **Preferences:** preferred agency, used only to break near-ties; display currency; dives per day; boat, shore or both; how to treat a regulator free-flow that the shop handled well.
4. **Liveaboards** (asked only the first time you request one): cabin type to compare, ranking (comfort per dollar, safety then price, or cheapest that passes the safety check), and whether nitrox counts in the price.

Every question has a default, and you can say "skip" to use all of them.

**Where the profile is saved:**
- `~/.config/dive-shop-finder/profile.md` (macOS/Linux) or `%APPDATA%\dive-shop-finder\profile.md` (Windows).
- Or the path in the `DIVE_SHOP_FINDER_PROFILE` environment variable.
- In apps that can't save files (claude.ai), the skill prints a profile block. Paste it into your project instructions or at the start of a chat.

To edit, open the file or say "update my dive profile". If one request differs from your profile ("this time I bring my own gear"), the request wins for that run, and the skill asks before changing the profile. See `skills/dive-shop-finder/profile.example.md` for an example.

## Privacy

Search queries contain only the destination, month or season, shop, agency and source names, generic dive words, and currency codes for one exchange-rate lookup (full list in `references/privacy.md`). Nothing from your profile is searched. The inquiry draft uses placeholders for your name, contact and sizes. The profile never stores names, contacts, age, nationality or health information.

## Tests

`tests/` holds offline fixtures for prompt-injection, blockers, liveaboards and profile setup. See `tests/README.md` for how to run them. They are not part of the installed skill.

## License

[CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) — © 2026 tujh-tujh.

You may share and adapt this skill for **non-commercial** purposes if you credit the author with a link to this repository, link to the license, and say whether you changed it. For commercial use, ask first via the repository. See `LICENSE` and `NOTICE`.
