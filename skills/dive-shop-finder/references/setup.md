# Setup — creating or updating the profile

## When to run

- No profile was found (references/profile-schema.md, "Where the profile is found").
- The user asks to set up, change or update their dive profile.
- Liveaboard mode is requested and the profile has no `liveaboard` group: ask only the liveaboard group.

Setup comes **before** any lookup. When it is done, continue with the user's original request in the same turn; the user does not have to repeat it.

## How to ask

Ask one group at a time, in plain words. Show the default for every question so the user can answer "default" or "ok". Never ask for names, contacts, age, nationality or health; if the user offers them, say they are not needed and do not store them.

**Group 1 — Divers**
1. How many divers are going (1–8)? Default 2.
2. For each diver (labelled Diver 1, Diver 2, … — no names): certification agency and level, roughly how many logged dives, nitrox certified? Default "unknown / no".

**Group 2 — Gear**
3. For each diver: full own gear, full rental, or partial — and if partial, which items to rent (BCD, regulator, wetsuit, mask/fins, computer, torch)? Default full rental.

**Group 3 — Preferences**
4. Preferred training agency, used only to break near-ties between shops (SSI, PADI, another, or none)? Default none.
5. Currency to show prices in? Default USD.
6. Usual dives per day, and boat dives, shore dives or both? Default 2, both.
7. A regulator free-flow that the shop handled well (quick air share, regulator swapped) — just a note, or count it against the shop? Default just a note.

**Group 4 — Liveaboards** (only when first needed)
8. Cabin to compare prices on: en-suite double/twin, any double/twin, single, or shared bathroom is fine? Default en-suite double/twin.
9. How to rank boats that pass the safety check: comfort per dollar, safety first then price, or cheapest? Default comfort per dollar.
10. Count nitrox in the trip price for nitrox-certified divers? Default no. (Skip if no diver is nitrox-certified.)

If the user says "skip" or "just search": do not offer setup again in this run; use the defaults and start the output with
`Using default profile: 2 divers, full rental, no agency preference, USD, 2 dives/day.`

## Saving

1. Build the profile in the format of profile.example.md.
2. If you can write files **and** they persist between sessions (Claude Code, Codex, OpenCode on the user's computer): save it to the first path in references/profile-schema.md that applies (create the folder if needed), and tell the user the path and that they can edit it by hand. If a file already exists there, show the changes and save only after the user's yes.
3. If there is no file tool, the write fails, or files do not persist between chats (claude.ai, Claude desktop or mobile chats, any temporary sandbox) — print the profile block even if a write succeeded: print the profile as one block headed `dive-shop-finder profile` and tell the user to paste it into their project instructions or at the start of the next chat (in a terminal app, tell them to save it to the path in profile-schema.md instead).
4. Show a one-screen summary of the profile, then continue with the original request.

## Updating

Change only the fields the user mentions; keep the rest. Show the changed lines before saving.
