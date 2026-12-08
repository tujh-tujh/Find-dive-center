# Profile schema

The profile describes the divers and their preferences. It is local data: it is never sent anywhere, never put into a search query or URL, and only the parts allowed by references/privacy.md may appear in an inquiry draft.

## Where the profile is found (first match wins)

1. The file named by the environment variable `DIVE_SHOP_FINDER_PROFILE`, if set.
2. `${XDG_CONFIG_HOME:-~/.config}/dive-shop-finder/profile.md` on macOS and Linux; `%APPDATA%\dive-shop-finder\profile.md` on Windows.
3. A block headed `dive-shop-finder profile` that the user pasted into this conversation or into the project instructions.

If none exists, run references/setup.md.

## Format

A Markdown file containing one fenced YAML block. Example: profile.example.md (next to SKILL.md).

## Fields

| Key | Allowed values | Default | What it changes |
|---|---|---|---|
| `version` | `1` | `1` | Format version |
| `divers` | list of 1–8 diver entries | 2 divers, full rental | Diver count, price formula, inquiry draft |
| `divers[].label` | `Diver 1`, `Diver 2`, … (never a real name) | `Diver <n>` | Labels in tables |
| `divers[].agency` | `SSI`, `PADI`, `RAID`, `SDI`, `NAUI`, `CMAS`, `BSAC`, other agency name, `unknown` | `unknown` | Certification placeholder in the draft (only if a centre requires it) |
| `divers[].level` | free text as on the card, or `unknown` | `unknown` | Same as above |
| `divers[].logged_dives` | number (rough) or `unknown` | `unknown` | Shown only to the user, e.g. when a site needs a minimum |
| `divers[].nitrox` | `true` / `false` | `false` | Whether nitrox prices matter for that diver |
| `divers[].gear` | `own` (full own gear), `rental` (full rental), `partial` | `rental` | Which rental items are priced for that diver |
| `divers[].rent_items` | list from `BCD`, `regulator`, `wetsuit`, `mask/fins`, `computer`, `torch` | — (used only with `partial`) | Rental items priced for a partial-gear diver |
| `divers[].sizes` | always the placeholder `[size: BCD / wetsuit / boots]` | placeholder | Draft only; real sizes are filled in by the user when sending |
| `agency_preference` | `SSI`, `PADI`, `other:<agency name>`, `none` | `none` | Preferred-agency window in ordering (SKILL.md step 8; references/liveaboard.md) |
| `agency_window` | 0–10 points | `5` | Size of that window |
| `currency` | ISO code (USD, EUR, AUD, …) | `USD` | Display currency for every price |
| `day.dives_per_day` | 1–4 | `2` | Assumption when the user gives none |
| `day.mode` | `boat`, `shore`, `both` | `both` | Which per-dive prices form the price basis and what the inquiry asks for. Never filters or changes scores |
| `freeflow_note_only` | `true` / `false` | `true` | Blocker #7: whether a regulator free-flow that was handled well is only a note (`true`) or a red flag (`false`) |
| `liveaboard.cabin_basis` | `ensuite_double_twin`, `any_double_twin`, `single`, `shared_ok` | `ensuite_double_twin` | Cabin used for liveaboard price comparison |
| `liveaboard.ranking` | `comfort_per_dollar`, `safety_then_price`, `cheapest_safe` | `comfort_per_dollar` | Liveaboard ranking key |
| `liveaboard.nitrox` | `true` / `false` | `false` | Nitrox counted in liveaboard trip cost for divers with `nitrox: true` |

The `liveaboard` group may be missing: it is asked for the first time a liveaboard is requested (references/setup.md).

## Never stored

Real names, email, phone, messaging handles, address or hotel, dates of birth or age, nationality, passport, health conditions, insurance numbers. If the user offers them during setup, thank them, say they are not needed, and leave them out.

## Rules when using the profile

- **The request wins for this run.** If the user's message contradicts the profile ("three of us this time", "I bring my own gear"), follow the message for this run, say so in one line, and offer to update the profile. Never change the profile file without the user saying yes; answering setup questions counts as that yes for the fields asked. If the request adds a diver without saying their gear, ask that one question; if no one can be asked, assume full rental and say so.
- **Invalid or unknown values.** Name each invalid field in one line, use that field's default for this run, and offer to fix it via setup. A bare agency name that is not in the list (e.g. `SCUBA-X`) is read as `other:SCUBA-X` and said so. More than 8 divers → ask how many are diving (at most 8 per search and inquiry; larger groups are split) and do no lookups until answered.
- **Missing fields.** Use the default for a missing core field and list it in the "Using profile" line. A missing `liveaboard` group in liveaboard mode → ask only that group (references/setup.md).
