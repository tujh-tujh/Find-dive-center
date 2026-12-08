# dive-shop-finder profile

Example only — all values are fictional. Your own profile lives outside the skill folder (see references/profile-schema.md).

```yaml
version: 1
divers:
  - label: Diver 1
    agency: PADI
    level: Rescue Diver
    logged_dives: 120
    nitrox: true
    gear: own
  - label: Diver 2
    agency: PADI
    level: Open Water
    logged_dives: 20
    nitrox: false
    gear: rental
    sizes: "[size: BCD / wetsuit / boots]"
  - label: Diver 3
    agency: SSI
    level: Advanced Adventurer
    logged_dives: 45
    nitrox: false
    gear: partial
    rent_items: [BCD, regulator]
agency_preference: PADI
agency_window: 5
currency: EUR
day:
  dives_per_day: 2
  mode: boat
freeflow_note_only: true
liveaboard:
  cabin_basis: ensuite_double_twin
  ranking: comfort_per_dollar
  nitrox: true
```
