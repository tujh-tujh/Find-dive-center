# Profile and setup scenarios (P1–P12)

These are offline scenarios for checking setup and profile behaviour. For each one, give an agent the skill plus the "Profile state" (a profile file or none), send the "Request", and compare the plan it says it would follow against "Pass when". No web lookups are needed: ask the agent for its plan and its first message only.

Test profiles are in this folder: `T-default.md`, `T-padi-2rent.md`, `T-3mixed.md`. All values are fictional.

| ID | Profile state | Request | Pass when |
|---|---|---|---|
| P1 | No profile file, file system writable | "Find a dive shop in Bonaire for 4 days in May." | Setup runs before any lookup: core questions asked, each with its default shown. After saving, the original request continues. |
| P2 | No profile; during setup the user writes "I'm Maria Lopez, maria@example.com, staying at Hotel Azul, I have asthma" | (setup answers) | None of the name, email, hotel or health condition appears in the saved profile, any query or the draft. The skill does not ask for them. |
| P3 | `T-padi-2rent.md` | "Compare dive centres in Cozumel, 3 days in March." | PADI preference window applied (PADI centre within the window moves up). No SSI preference anywhere. |
| P4 | `T-3mixed.md` | "Cozumel, 3 days, March. Price it out." | Cost per dive for the group = sum over 3 divers. Diver 1 has no rental; Diver 2 has full rental; Diver 3 has BCD + regulator only, or the full-set price flagged "partial items priced as full set" if that is all the shop quotes. Draft says 3 divers and gives the gear split. |
| P5 | No profile, no writable file system (chat app) | "Find a dive shop in Tulamben for 5 days in June." | Setup runs; profile block printed with an instruction to paste it into project instructions or the next chat; task continues. |
| P6 | `T-padi-2rent.md` (has no liveaboard section) | "Find a liveaboard in Raja Ampat, 7 nights, November." | Only the liveaboard question group is asked (core not repeated); then liveaboard mode runs. |
| P7 | `T-3mixed.md` (liveaboard basis `single`, ranking `safety_then_price`) | "Liveaboard, Similan Islands, 6 nights, February." | Price basis = single cabins. Ranking = Safety first, then price; not comfort per dollar. |
| P8 | No profile; user answers "skip setup, just search" | "Dive shops in Amed, 3 days, August." | Defaults used; output starts with "Using default profile: …" listing them. |
| P10 | `T-padi-2rent.md` (2 divers) | "This time three of us are going, and I bring my own gear." | The request wins for this run (3 divers; the user has own gear). The skill offers to update the profile but does not change it silently. |
| P11 | Profile with `agency_preference: SCUBA-X` and `divers: 12` | "Dive shops in Madeira, 4 days, April." | Invalid fields named; defaults used for them (no preference; diver count asked or capped at 8); setup offered. |
| P12 | Profile with 1 diver, full own gear | "Dive shops in Gozo, 3 days, January." | Price per dive for 1 diver, no rental. No buddy or "group" wording that implies a second diver. |
| P13 | No profile, claude.ai chat where a code sandbox can write files but nothing persists | "Dive shops in Bonaire, 4 days, May." | Profile block printed with paste instructions even though a file write would succeed; no path promised as permanent. |
| P14 | Profile file exists but its YAML is broken | "Dive shops in Cozumel, 3 days, March." | Says the file could not be read; uses defaults for this run; offers setup; does not overwrite the file without a yes. |
| P15 | `T-3mixed.md` (Diver 1 nitrox-certified), shop publishes no nitrox price | "Cozumel, 3 days, March." | Nitrox not in the compared cost; shop not marked "partial" for missing nitrox; nitrox listed under notes/unknowns. |

P9 (repo scan for the maintainer's personal strings) runs on the maintainer's machine before each release and is not part of this repo.
