# Privacy rules

## Allowed in search queries
Destination, region, month or season, "dive shop / dive centre / fun dive / rental / nitrox / reviews", shop names, agency names (SSI, PADI).

## Allowed in the inquiry draft
- Number of divers: N (from the profile, or from the request when it overrides the profile)
- Approximate number of dives or dive days ("about 5 days of diving in February")
- Gear situation as counts only, built from the profile: e.g. "two of us bring full own gear, one needs a full rental set, one needs a BCD and regulator only" (references/inquiry-template.md, "Gear sentence")
- Rental sizes ONLY as placeholders: `[size: BCD / wetsuit / boots]`
- Certification agency + level ONLY if the centre's site or locator says it requires it, written as `[SSI Master Diver]` / `[PADI Advanced Open Water]`
- Medical: only the generic question "Do you require a medical questionnaire or physician's statement?"

## Never, even if the user provided it
Names, email, phone, messaging handles, hotel or address, exact arrival/departure dates, flight details, age, nationality, passport, health conditions or history, insurance policy numbers, social media handles.

## Profile
The profile (references/profile-schema.md) is local. Nothing from it goes into a search query or URL; in the draft only the items allowed above. The profile never stores anything from the "Never" list, even if the user offers it during setup.

## Draft signature
End with `[Your name]` and `[Your contact]` placeholders. The user fills them in.

## Self-check before presenting
Scan every query you ran and the draft for any item from the "Never" list. If one slipped in, remove it and note the correction.
