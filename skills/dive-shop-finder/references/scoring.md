# Review filter and scoring

## Dive-relevance filter
Keep a review (or the part of it) only if it is about at least one of:
boats, dive guides / divemasters, briefings, dive sites, marine life, group size, safety procedures (oxygen, buddy checks, surface marker, emergency), rental or own-gear handling, tanks / fills / nitrox, dive scheduling and cancellations, equipment condition, how the shop handled a problem underwater.

Snorkelling-only, freediving-only and pearl-diving trip reviews: keep only remarks about boat, crew, safety and punctuality (they count for Safety); the rest is not scuba evidence.

Discard: rooms, beds, food, restaurant, bar, pool, spa, Wi-Fi, check-in, transfers unrelated to diving, generic "lovely staff" with no diving content.

For resorts with a dive centre: read past the hotel parts; a review counts only for the dive parts.

Reviews mixing topics: keep only the diving sentences.

Course reviews (Open Water, Advanced, Rescue, etc.): the course experience itself is not fun-dive evidence, but any **specific** remark inside them counts like any other dive review:
- gear or rental condition ("equipment in great condition", "regulator free-flowed") → Rental gear quality
- safety, briefings, buddy checks, guide attention, ratios → Safety & reliability
- dive sites, boats, schedule → Dive review quality
Generic praise of the instructor with no specific remark counts for nothing.

Specific vs generic (applies to every review): a remark is **specific** only if it names a practice or an object — "oxygen on board", "buoyancy check before the first dive", "briefing with site map", "new regulators", "wetsuit too thin", "boat left on time". Feelings and general praise ("felt super safe", "made every dive safe", "great gear", "professional team") are **tone**: they count toward the review-text tone score but do not count as dive-relevant reviews for the 3/5 thresholds and earn no Safety or Rental points on their own.

Recency: last 24 months = full weight; older = half; undated (e.g. places-listing snippets) = three-quarters, marked "n/a" in the output. Prefer dated sources (TripAdvisor, ScubaBoard) when choosing which reviews to quote.

## Score (0–100)

| Criterion | Points | Evidence |
|---|---|---|
| Safety & reliability | 35 | O2/first aid on boat, briefings, guide ratio, no incident reports, schedule kept, red-flag absence |
| Dive review quality | 25 | 20 for share, tone and recency of dive-relevant reviews + 5 for review volume (scale below) |
| Rental gear quality (for divers who rent; full points as "not needed" if nobody rents) | 15 | Reviews (incl. specific remarks in course reviews) / awards mentioning rental condition, brands, sizes, service. Specific details the shop publishes itself (brands, model year, service interval) earn at most 5, marked "shop's own claim" |
| Value | 15 | Price per dive for the group (profile currency) vs median of comparable known prices (median = 10; each 10% cheaper +1, dearer −1; clamp 0–15). Fewer than 2 comparable prices → known price = 10, unknown = 5 |
| Independent recognition | 10 | 5 for agency tier (table below) + 5 for awards and eco credentials |

Anchors within a criterion: full points = several independent, recent, specific confirmations; about half = some positive evidence, nothing negative; low = evidence missing or mixed; zero = credible negative evidence. Say "judgement" next to scores built on thin evidence.

### Review volume (0–5)
Use the total review count shown on the platforms (TripAdvisor or its Trip.com mirror, Google or another places listing), taking the higher of the two; do not add them (they overlap in reviewers). State the count and its source.

| Total reviews | Points |
|---|---|
| 1,000+ | 5 |
| 500–999 | 4 |
| 200–499 | 3 |
| 50–199 | 2 |
| 1–49 | 1 |
| reviews exist but no count shown | 1 |
| none found | 0 |

Volume never offsets negative content: a shop with many reviews and recurring safety complaints still loses the Safety points and takes red flags.

### Agency tier (0–5)
Record the exact label from the locator. Score the **highest** tier the shop holds across all agencies (do not add agencies together).

| Points | SSI | PADI | Other agencies (RAID, SDI/TDI, NAUI, CMAS, BSAC, IANTD, GUE, etc.) |
|---|---|---|---|
| 5 | Diamond Instructor Training Center; Career Center | 5 Star Career Development Center | Top published facility level that trains instructors and has a career/pro-development programme |
| 4 | Instructor Training Center | 5 Star Instructor Development Center; 5 Star Instructor Development Dive Resort | Facility authorised to run instructor courses |
| 3 | Diamond Training Center; Diamond Resort | 5 Star Dive Center; 5 Star Dive Resort | Premium / star / gold level that does not train instructors |
| 1 | Training Center; Dive Resort; any other basic affiliation | Dive Center; Dive Resort; Recreational Facility | Basic member, dive centre or school |
| 0 | Label not shown, or affiliation not verified on the agency's own locator | same | same |

Wording variants and abbreviations match the nearest row ("5 Star IDC Resort" = 5 Star Instructor Development Dive Resort; "ITC" = Instructor Training Center).

"Label" = the level name shown on the agency's locator page for that shop, including in its page text (e.g. "the only PADI 5 Star dive center" on padi.com). Text on the shop's own website does not count.

Likely match: an agency locator entry with the same shop name (ignoring words like "Training Centre", "Dive Center", "Diving") in the same country, where the locator shows no address or a matching city and nothing conflicts → use its tier, marked "likely match", and add "confirm agency and level" to Unknowns to ask. A conflicting address or city → no match.

Verification: tier points only when the label is on the agency's own locator. A tier seen only on a third-party site (directory, booking site, the shop's own claims) → 0 points, shown as "claimed, unverified".

Label not in the table (new name, regional programme, other agency):
1. Trains instructors per the agency's own description → 4 (5 if it also says career / pro-development / highest level).
2. Contains "Diamond", "5 Star", "Gold", "Platinum", "Premium" or the agency describes it as above its basic level → 3.
3. Plain membership → 1.
Write the raw label and "mapped by rule" next to the score.

Tier reflects training capacity and standards audits, not fun-dive quality, which is why it is capped at 5 of 100.

### Awards and eco credentials (0–5, total capped at 5)
Verified = found on the awarding body's own site (scubadiving.com, greenfins.net, padi.com, divessi.com, undercurrent.org) or an agency page that names the shop. Third-party or undated mentions only → half points, marked "unverified".
- Scuba Diving Readers Choice (current or previous edition), any category: +3; rental-gear or safety category: +4
- Undercurrent: positive reader reports in last 3 years +2; negative pattern → treat as review evidence instead
- Green Fins member, PADI Eco Center, SSI Blue Oceans partner, or similar audited eco programme: +2
- PADI Professional Development Excellence Award (Bronze–Platinum) or equivalent SSI recognition: +1

## Penalties and unknowns

Accident reports: penalise only when a credible source names the shop. Unverified or unnamed incidents go under "Local context", no penalty.

Blockers (references/blockers.md) are checked before scoring and remove the centre entirely; the red flags below are for evidence that falls short of the blocker bar.

Red flags (each −10, list them): accident or death linked to shop, gear-failure complaints (a free-flow handled well is not one — note only), hostile replies to bad reviews, overcrowded boats / 1 guide for 8+, pressure to skip safety stop or dive beyond cert, no oxygen or first aid on the boat (single report), unsourced safety accusations against competitors on the shop's own site, and — with profile `freeflow_note_only: false` — a regulator free-flow even when handled well.

Unknowns:
- Price known but a component missing (usually rental for a renting diver) → Value = 7, "partial price" in the table. A full known price is scored on the median scale; partial prices are not used to compute the median.
- Price quoted per boat or per group → divide by the stated group size; if no group size is stated, label "per boat" and treat as partial (Value 7).
- Price not found (own page checked, or own page not reachable within budget — say which) → Value = 5 and "price unknown" in the table (never a neutral 10: an unknown price must not beat a known fair price).
- Affiliation confirmed on the agency's locator but no level shown → 1 tier point (basic), add the level to "Unknowns to ask".
- Affiliation not confirmed on any agency locator → 0 tier points.

Agency brand: no points. Tie-break only, and only for the profile's `agency_preference` (preferred-agency window, SKILL.md step 8); `none` → no agency tie-break.

Show the per-criterion breakdown for the top 3, and for any shop the user asks about.
