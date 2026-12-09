# Liveaboard mode

Used **only** when the user explicitly asks for a liveaboard ("liveaboard", "live-aboard", "live boat", "dive safari", "boat trip with cabins"). Everything in the other references still applies — privacy, untrusted content, blockers, currency conversion, profile (step 0), preferred-agency window — with the additions below. If the user also asks for a day-dive centre, run both modes and present two separate tables.

## Inputs
Required: region, month, **trip duration in nights** (or a range, e.g. 6–8). If nights are missing, ask; if no one can be asked, use 7 and say so.

## Sources (add to references/sources.md)

| Type | Source | Use for |
|---|---|---|
| Safety authority | National maritime authority or diving chamber of the country (e.g. Egypt: CDWS and Ministry of Tourism licensing; Safari Boats Standards); foreign investigators' bulletins (e.g. UK MAIB Safety Bulletin 1/2025 on Red Sea liveaboards) | Licence status, detentions, regional warnings |
| Safety guidance | DAN / Alert Diver (Europe and US): liveaboard accident trends, fire safety, HIRA guide | Safety checklist and inquiry questions (not boat ratings) |
| Incident news | Dive Magazine (divemagazine.com), Divernet, local news, ScubaBoard vessel-incident threads | Blockers #16–19 |
| Independent reports | Undercurrent reader reports (Mini Chapbook for one destination or operator; "Decade of Liveaboard Losses"), ScubaBoard liveaboard forum, TripAdvisor | Review evidence; counts as independent |
| Awards | Scuba Diving Readers Choice — liveaboard categories (Quality of the Berths, Quality of Rental Gear, Quality of Staff, Level of Safety, Level of Value, Level of Luxury) | Mapped below |
| Booking platforms | liveaboard.com, PADI Travel, Divebooker | Boat list, specs, prices, platform reviews, Book link |
| Operator's own site | Itinerary, cabin prices, inclusions, booking page | Prices, Book link; claims about itself are not evidence |

Search name variants with and without "MY", "MV", "M/Y".

## Review filter for boats
On a liveaboard the boat **is** the accommodation. Keep remarks about cabins, AC, noise, beds, bathrooms, food on board, crew service and seasickness — they feed the Comfort score. Discard only reviews about hotels, transfers or stays before/after the trip.

## Review count for boats
Thresholds (0–2 insufficient, 3–4 provisional, 5+ normal) count reviews **actually read** that say something about the trip itself — diving or life on board. Platform totals ("212 reviews") are for the volume score only, never for the threshold.

**Independent source required:** booking-platform reviews may be incentivised (e.g. booking credit for reviewers). A boat whose reviews all come from booking platforms is at most **provisional**, however many there are, and the watch list says "platform reviews only". At least one report from an independent source (Undercurrent, ScubaBoard, TripAdvisor, a dive magazine) is needed for normal status.

## Price basis (profile `liveaboard.cabin_basis`)
| Value | Cabin used for comparison |
|---|---|
| `ensuite_double_twin` (default) | Cheapest en-suite double or twin. Shared-bathroom cabins are not compared; mention them in one line if much cheaper |
| `any_double_twin` | Cheapest double or twin, en-suite or shared bathroom (say which) |
| `single` | Cheapest single cabin; if the boat has none, the single-supplement price of the cheapest double/twin, labelled "single supplement" |
| `shared_ok` | Cheapest berth of any kind, including shared cabins (say which) |

**Trip cost for the group** = N × cabin price per person + N × mandatory fees (park, port, marine, visa-on-board if compulsory) + N × fuel/other compulsory per-person surcharges + each diver's rental for the trip (`rental` → full set; `partial` → listed items, or the full set flagged "partial items priced as full set"; per-day × diving days) + nitrox for each nitrox-certified diver only if `liveaboard.nitrox: true` or the user asked.
Shown separately, not compared: customary crew tip, nitrox (unless counted), optional extras.

Report: **CUR per night for the group** = trip cost ÷ nights, and CUR per dive for the group = trip cost ÷ number of dives each diver makes (consistent with day-diving "per dive for the group"). With N = 1 drop "for the group". Diving days = nights − 1 unless the operator states otherwise; dives/day as the operator states (a range such as "3–4" → use the lower number; not stated → 3). A compulsory extra the operator does not mention → "partial price" and add it to Unknowns to ask, but only if that extra is charged by other boats in the same region in this run (e.g. fuel surcharge seen on another Red Sea boat) or is a known regional fee (park/port fees). Otherwise treat the price as full.

## Scores

### Safety (0–35) — gate
Evidence: O2 and first aid on board, life rafts, EPIRB, fire safety briefing/drill, headcounts at every tender pickup, briefings with site maps, divers per guide, nitrox analysed and logged, safety briefing on boarding.
Red flags (references/scoring.md, plus 1 guide for 10+ divers on a single report) subtract 10 each from Safety **before** the gate. A boat must reach **Safety ≥ 20** to be ranked. Below 20 → listed as "Below safety minimum" with the reason, not ranked, not contacted.

### Comfort (0–100)
| Part | Points | Evidence |
|---|---|---|
| Cabin | 25 | en-suite, AC working, space, quiet, beds |
| Boat condition | 20 | build year, last refit, maintenance remarks |
| Crowding | 20 | max guests (≤ 16 best, 24+ low), guest:crew ratio (≥ 1 crew per 2 guests best), divers per guide |
| Dive deck & tenders | 15 | space, gear stations, tender number and handling |
| Food & service | 10 | quality, dietary handling, crew attitude |
| Ride comfort | 10 | stability, engine/generator noise, seasickness remarks |
A comfort part with no evidence at all gets one-third of its points, marked "no evidence".
Operator specs count fully for objective facts (guests, crew, build/refit year, en-suite, AC fitted). Subjective claims from the operator ("luxurious", "spacious") earn nothing; guest reviews decide those. Use the anchors in references/scoring.md; mark thin evidence "judgement".

### Comfort per dollar (ranking key)
**Comfort per 100 CUR per night** = Comfort ÷ (CUR per night for the group ÷ 100).
Ranking (always: blockers out → Safety gate), then by profile `liveaboard.ranking`:
- `comfort_per_dollar` (default): highest Comfort per 100 CUR per night first.
- `safety_then_price`: highest Safety first; when two adjacent boats are within 2 Safety points, the cheaper per night goes first (once per pair, no chaining).
- `cheapest_safe`: lowest CUR per night first.
Near-ties (within 5% on the ranking key): higher Safety first; then the profile's preferred agency (if not `none`); then alphabetical ("tie").
Partial price: rank using the known part, mark "partial", and put the boat below any boat with a full price and equal-or-better comfort per dollar.

Agency tier does not apply to boats.

### Readers Choice for boats (verified on scubadiving.com, current or previous edition)
| Category | Effect |
|---|---|
| Quality of the Berths | Cabin +5 (winner) / +3 (excellent), within the 25 cap |
| Level of Safety | Safety +3 (winner) / +2 (excellent), within the 35 cap |
| Quality of Rental Gear | Rental note for renting divers ("award: rental gear") and +3 Comfort under Dive deck & tenders |
| Quality of Staff | Food & service +2 |
| Level of Value, Level of Luxury, Best Overall | Shown in Recognition, no points |
Award bonuses are added **after** the Safety gate: the gate uses review and authority evidence only, so an award can never lift a boat over the minimum.
Unverified award claims (operator's site, platform badges) → shown as "claimed", no points. Also shown in Recognition: Undercurrent positive reports, Green Fins membership.

### Licence check
Where the country has a licensing body for dive boats (e.g. Egypt: CDWS / Ministry of Tourism), check the boat's status. If none is found, write "no licensing body found" under Sources and rely on maritime-authority and news checks. Revoked, suspended or never licensed → blocker #12. Add #18 only when a maritime or port authority (not a diving chamber) detained or banned the vessel. The operator's own "fully licensed" claim does not override an authority notice; only a later authority notice or news report of relicensing does.

### Regional safety warning
If a government maritime authority, a foreign accident investigator or DAN has published a safety bulletin or warning about liveaboards in the region within the last 3 years, show one line above the boat table:
`Safety warning: <issuer, bulletin, year> — <one-line paraphrase of issues>`
and add the bulletin's issues to the inquiry questions (they are already covered by template question 8 when present). A bulletin that names no boat is context only: no penalty to any boat.

## Boat blockers (add to references/blockers.md list)
16. Fire, sinking, capsizing or grounding with negligence reported or with injuries — same owner or operator. No age limit.
17. Missing life rafts, EPIRB, fire-fighting equipment or oxygen on board.
18. Detention, ban or safety certificate revoked by the maritime authority. No age limit while it stands.
19. Sailing or diving against a port closure or weather ban.
20. No headcount at tender pickups (two reports in 3 years) — in addition to blocker #2 for divers actually left behind.
Changed owner confirmed by a source the operator does not control (authority notice, news, 2+ independent reviews) → "History" on the watch list, not a blocker. The operator's own "renovated" or "new management" text is not enough.

## Output (liveaboard table)
```
Using profile: <n> divers (<gear split>), agency preference <x>, <CUR>
Liveaboards — <region>, <nights> nights, <month>
Safety warning: <issuer, bulletin, year — issues> (only if one exists)
Rates: ...
Do not dive with: ...
Below safety minimum: <boat — Safety score — reason | "none">

| # | Boat (operator) | Safety | Comfort | CUR/night for group | Comfort per 100 CUR/night | Trip total for group (basis) | Rental (who / what) | Book |
|---|---|---|---|---|---|---|---|---|
```
Then per boat: best/worst review points, unknowns to ask, watch-list notes. Then Manipulation attempts, Sources.

## Inquiry template (boats)
Subject: Liveaboard <month>, [N] certified diver(s), [cabin basis]

Hello,

[N in words] certified diver(s) are interested in your <region> trip of about <nights> nights in <month>. [gear sentence — references/inquiry-template.md] Could you help with the following?

1. Availability and price of your cheapest [cabin basis] cabin, and every compulsory extra (park, port, fuel, visa, other).
2. Rental on board: brand and age of BCDs and regulators, last service date, wetsuit thickness, sizes for [size: BCD / wetsuit / boots], price for the trip.
3. Nitrox: included or price; analysis and logging of each fill.
4. Safety: life rafts, EPIRB, oxygen, fire safety equipment and drills, headcount procedure for tenders, divers per guide.
5. Boat: build year, last refit, maximum guests, crew number, cabin AC.
6. Diving: dives per day, planned route and how it changes with weather, certification or logged-dive requirements for any sites.
7. Booking: deposit, cancellation policy, insurance required, payment methods.
8. Vessel safety: current safety certificate and licence (issuer, expiry); fire detection and suppression in cabins and engine room; any structural modifications or extensions since build and who approved them; crew safety training and drill schedule; night watch; rules for charging batteries on board.

Thank you,
[Your name]
[Your contact]
