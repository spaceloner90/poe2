---
name: poe2-universal
description: >-
  Evergreen Path of Exile 2 mechanics, trade search rules, live poe.ninja economy
  API workflow, Trade League buy-vs-craft strategy, Vaal Orb corruption rules
  (Unique vs. Rare), Jewellery Catalysts, Flasks/Charms, Weapon Set swapping,
  and local Path of Building 2 data verification. Use across any character or league.
---

# Path of Exile 2 — Universal Mechanics, Trade & Economy

## 1. Local Data Verification & Live Economy API
- **Verify mechanics from local Path of Building 2 game data** whenever available instead of guessing from memory or PoE1 habits:
  - Item modifiers: `PathOfBuilding-PoE2/Data/ModItem.lua`
  - Socketables (Runes / Soul Cores / Idols / Gazes / Legacies): `PathOfBuilding-PoE2/Data/ModRunes.lua`
  - Jewels & Corrupted implicits: `PathOfBuilding-PoE2/Data/ModJewel.lua`, `Data/ModCorrupted.lua`
  - Flasks & Charms: `PathOfBuilding-PoE2/Data/ModFlask.lua`, `Data/ModCharm.lua`, `Data/Bases/flask.lua`, `Data/Uniques/flask.lua`
  - Skills & Supports: `PathOfBuilding-PoE2/Data/Skills/act_*.lua`, `sup_*.lua`, `Data/Gems.lua`
  - Formulas & Tree: `PathOfBuilding-PoE2/Modules/CalcOffence.lua`, `Modules/CalcTools.lua`, `TreeData/*/tree.json`
- **Query `poe.ninja`'s live PoE2 Currency Exchange API** instead of relying on stale prices:
  - Endpoint: `https://poe.ninja/poe2/api/economy/exchange/current/overview?league=<LEAGUE_URL_ENCODED>&type=<TYPE>` (include a descriptive `User-Agent`).
  - Supported `type` values: `Currency`, `UncutGems`, `Forgemarks`, `Abyss`, `Verisium`, `Fragments`, `Essences`, `Runes`, `SoulCores`, `Idols`, `Delirium`, `Breach`.
  - Always check **`core.rates`**, **`lines[].primaryValue`** (in Divines), **and `lines[].volumePrimaryValue`** (daily volume in Divines):
    - `< 1 Div` volume = very thin/skewed (wide spread, unreliable fill).
    - `1–10 Div` = moderate/thin (verify live Ange book).
    - `15+ Div` = genuinely liquid.
- **Ange (Currency Exchange) vs. Exiled Exchange 2 / Merchant Tabs:**
  - Exiled Exchange 2's top summary uses lagged hourly averages, while its bottom table shows Merchant/stash tab listings (often stale/AFK `1 Regal` listings that buyers skip for Instant Buy).
  - For thin stackables (low-lvl Uncut Gems, Lesser/Regular Runes & Essences, crafting mats), **always price off Ange's live `Competing Trades` (`Alt` hover)**—buyers pay a big Instant Buy premium.
  - Route minor currencies through **Exalted Orbs** and watch **Gold fees**.

## 2. Trade Search & Valuation Rules
- **Trade is global across gateways** (all regions share the same league economy).
- **Click any stat line in Trade results** (`Physical DPS`, `Physical Damage`, `Armour`, or any mod) to sort the entire search by that stat.
- **Hidden `+20%` Quality assumption:** Trade's displayed `Physical DPS` and `Armour` lines assume `+20%` Quality. Always normalize quality and socketed runes when comparing against an already-upgraded item.
- **`EXPLICIT` vs. `PSEUDO` filters:**
  - Use **`EXPLICIT`** filters for Life and Armour on Armour pieces so socketed Runes (`Body Rune`, `Iron Rune`) and Strength-to-Life don't pollute search results.
  - Use **`PSEUDO` `+#% total to <Element/Chaos> Resistance`** on Rings/Amulets so Trade automatically matches every combination of implicit (`Sapphire` / `Topaz` / `Prismatic` / `Amethyst` / `Two-Stone`) + `All Elemental Resistances` + single + hybrid resists in a single search.
- **Filter discipline (`Count` & avoiding multi-mod taxes):**
  - Never set `Count: Min 3` on a 3-suffix armour piece when 1 suffix is already locked (e.g., `Armour-to-Ele`)—that leaves only 2 open suffixes!
  - **Split jobs across slots** instead of forcing 5–6 exact mods onto one item (e.g., avoid the "4-resist Ring tax" or forcing low-impact Flat Phys onto `+2 Melee` Gloves).
  - Always set **`Item Rarity: Non-Unique`** (or `Rare`) and **`Requirements → Max Int / Dex / Str`** when searching rare martial weapons/armour so off-stat bases don't flood results.
  - Always set **`Corrupted: No`** on un-anointed Amulets and un-catalyzed Jewellery.
- **Slow slams scale off per-hit damage, not APS-inflated pDPS:** On fixed-windup slams like Sunder (`Base Time = 1/APS + 0.7s`), *local* weapon Attack Speed only scales at ~50% efficiency while *global* Attack Speed scales 100%. **Click the `Physical Damage: XXX-YYY` line** on Trade results to sort by average hit—or set **`Weapon Filters → Attacks per Second: Max 1.15`** alongside `Physical DPS` to eliminate APS-inflated listings.
- **Exceptional White Bases:** Drop literally prefixed **`Exceptional ...`** with uncorrupted `21–30%` Quality and/or `+1` Extra Socket (`3`-socket 2H/Body, `2`-socket Helm/Gloves/Boots/1H). Always price-check `ilvl 81–82+` top endgame Exceptional bases by exact Base + Quality/Sockets + `ilvl` (can reach dozens to `100+` Divines).
- **Snipe-proofing rare crafting bases & multi-variant uniques you drop:** Whenever you find an **Uncorrupted 3–4 mod** high-ilvl endgame base with a **T1 chase mod** (e.g., `+5 Melee` on top-base `Greatsword`, `+3 Skills` Amulet, T1 `% Phys`) or a multi-variant unique (`Pale Sovereign's Demand` Affinities, `Megalomaniac`, `From Nothing`), always price-check by **exact Base Type + `Corrupted: No`** (and exact variant lines / `Identified: No` if unID'd)—never generic category floors. Also watch for **ghost/unbuyable Merchant Tab listings** sitting far below the real wall for days (if an Instant Buy sits 30%+ under the wall for 2–4 days, it's usually a locked/unbuyable tab—price just under the *real* wall, not the ghost!).

## 3. Trade League Golden Rule: Buy vs. Self-Craft
- **Default rule in Trade League (Day 3+): SELL crafting materials, BUY finished leveling/midgame gear.**
  - Crafting currencies (`Essences`, `Abyss Bones`, `Forgemarks`, `Greater`/`Perfect` orbs, `Vaal Orbs`) are priced by **endgame crafters and twink makers**, not campaign value.
  - Never burn 5–15 Exalts of crafting mats on temporary leveling gear when selling them on Ange buys multiple finished 2–5 Exalt upgrades.
- **When self-crafting *does* make sense in Trade League:**
  1. Near-free currencies (`Transmute`, `Augment`, salvaged `Artificer's`, ~1 Exalt mats).
  2. Dead trade brackets where no finished listings exist.
  3. True endgame (`ilvl 81+` / multi-Divine crafts) or **Endgame Self-Runeforging / Unique Vaaling arbitrage** where finished market listings carry large convenience markups.
  4. **SSF or Day 1–2 league start.**
- **Never buy a Level 20 Uncut Skill/Spirit Gem for off-meta gems — search pre-cut on Trade first:** Level 20 Uncut gems are priced by the #1 most meta skill in the league (and 21/20 Vaal gamblers), whereas pre-cut **Level 20** (or **Corrupted Level 20**) off-meta gems like `Time of Need` or `Hammer of the Gods` often sell for a fraction of the Uncut price. *(Similarly, finished `21/20` 5-support gems on Trade are usually 3× cheaper than self-Vaaling `~3+ Div` Lvl 20 Uncuts at ~1-in-8 odds.)*
- **Basic SSF / Day-1 2H Physical Weapon Craft:** Start from a **Magic** base with high **`% Increased Physical Damage`** → apply **`Essence of Abrasion`** (guaranteed Flat Phys + upgrades to Rare) → add 2 sockets + `Iron Runes`.

## 4. Vaal Orb Corruption Rules (Unique vs. Rare)
- **ALWAYS finish Quality, Artificer's Sockets, Item-Granted Skill Jeweller's Orbs, Anointing, Catalysts, and Runeforging BEFORE corrupting!** Once Corrupted, **Jeweller's Orbs CANNOT be used on item-granted skills** (e.g., `Anchor Drop` on `Tidebreaker` locks permanently at its natural `ilvl` socket count—4 supports / 5-link at `ilvl 78+`—unless you spend a `Perfect Jeweller's Orb` pre-Vaal!). Runes inside existing item sockets can still be overwritten after corruption.
- **On Unique Items (4 equal `25%` outcomes — NEVER bricks into a trash Rare!):**
  1. `25%` — **Add `+1` Extra Socket** (keeps all rolls intact; only on socketable slots—not Rings/Amulets/Belts/Caster weapons).
  2. `25%` — **Add Corrupted Enchant** (keeps all rolls + adds a red bonus mod).
  3. `25%` — **No Change** (just Corrupted).
  4. `25%` — **Reroll numerical values (`0.78×` to `1.22×`)** — only outcome that can downgrade stats, and half the time it over-rolls *above* max!
  - *(Note: `Omen of Corruption` from Early Access is no longer listed on Ange in Patch 1.0—use bare Vaal Orbs directly, or check Atziri's Temple corruption currencies like `Crystallised Corruption` for gems / `Vaal Blacksmith's Infuser` for weapon quality.)*
- **On Rare Items (HIGH BRICK RISK!):**
  - The `25%` reroll outcome acts like **1–3 Chaos Orbs**, deleting and replacing existing mods with random trash. **Never Vaal multi-Divine core Rare gear** unless you can casually replace a bricked piece.
- **`Corrupted` vs. `Twice Corrupted` (Gems & Gear):** At the same price and stats, **always pick single `Corrupted` over `Twice Corrupted`**. Both play identically, but `Twice Corrupted` has already spent its second corruption (Atziri's Temple / `Crystallised Corruption`) and can never be double-corrupted again, reducing future optionality/resale value.

## 5. Jewellery Catalysts, Flasks, Charms & Gems
- **Jewellery Catalysts (Breach):**
  - Quality currency for uncorrupted Rings & Amulets (`+1%` per Catalyst on Rare/Unique up to `20%`, or `40%` on `Breach Rings`). Buy regular Catalysts (skip `Refined ... Catalyst`, which are for Jewels).
  - Boosts **both Implicit and Explicit** mods matching the tag by `+20%` (rounded down). Elemental Catalysts (`Tul's` Cold, `Esh's` Lightning, `Xoph's` Fire) also boost `+All Elemental Resistances` because that line carries all three elemental tags.
  - **Cheap-unique check:** Before spending hundreds of Exalts catalyzing a cheap unique ring (e.g., `Polcirkeln`), check if a max-roll or Corrupted-enchant copy on Trade costs a fraction of the Catalysts!
- **Flasks & Charms:**
  - **`Glassblower's Baubles`** add up to `20%` Quality (`+20%` recovery) on **Life & Mana Flasks**, **NOT on Charms** (Charm quality is drop-only).
  - **Top Magic `Ultimate Life Flask` mods (`ModFlask.lua`):** Prefixes `Bubbling` (`28–30%` Instant, zero recovery penalty), `Seething` (Instant, `50%` less recovery), `Saturated` (`76–80%` Amount, ilvl 83), `Cautious` (`91–100%` more on Low Life, ilvl 82); Suffixes `of the Sylvan` (`0.25` Charges/s), `of the Chemist` (`30–32%` reduced Charges/use, ilvl 83), `of the Eternal` (`63–70%` Charges gained, ilvl 82).
  - **Top Magic Charm mods (`ModCharm.lua`):** Prefixes `Sunburst` (`+355–500` Guard, ilvl 75+), `Evergreen` (`Recover 285–350 Life`, ilvl 76+); Suffixes `of the Sylvan`, `of the Chemist`/`Brewer`, `of the Eternal`/`Perpetual`.
  - Finished Magic Flasks/Charms on Trade are usually far cheaper than rolling them yourself.
- **Skill & Support Gem Mechanics:**
  - **Support `Cost Multiplier` (e.g. `130%`) ONLY scales Mana/Life cast cost—NEVER Spirit reservation.**
  - **Support Gem attribute requirements** are cumulative across the entire character (`+5` Str/Dex/Int per Red/Green/Blue support). `+1` Level from Mastery supports does **not** raise attribute requirements.
  - **Exact Gem Stat Requirement Formula (`CalcTools.lua`):**
    `req = round((5 + (reqLevel - 3) * 1.7) * (multi / 100)^0.9) + 4` (0 if `< 8` or `multi == 0`).
  - **Whetstone Quality scaling:** Blacksmith's Whetstones grant less quality per orb on higher-ilvl weapons (e.g., `+2%` per Whetstone on mid-ilvl bases → 10 needed for `20%`). Use self-found Whetstones during campaign or buy already-qualitied used uniques.
- **Weapon Set Passive Points & Tree QoL:**
  - The campaign grants **`24` Weapon Set Passive Skill Points** that can allocate differently between **Weapon Set I** and **Weapon Set II**.
  - Clicking the **Weapon Lock (`I / II`)** lets a single weapon run two distinct passive trees automatically by binding different skills to Set I vs. Set II.
  - When swapping to a different Set II weapon, watch for **lost attributes** (e.g., losing `+Int` on Set I can disable Set II Spirit skills unless Set II travel nodes cover the Int!).
  - **In-place Attribute Node Swap:** Talk to The Hooded One → Refund Passives → click directly on an allocated `+5 Attribute` travel node to switch Str/Dex/Int in place without refunding anything past it.
- **Miscellaneous Endgame QoL:**
  - **Tier 16 Waystones & Atlas Sharing:** Tier 15 is the highest natural Waystone drop—**Tier 16s are created ONLY by Vaal-corrupting 6-mod T15s** (`+1` Tier). Save T16s for **Irradiated + Corrupted/Cleansed** (`Area Lvl 81–82`) nodes for max XP and `ilvl 82–84` drops. Atlas exploration, all Atlas Passive Trees, Gold, Stash, Withered Willow, and Stronghold are **100% shared across characters in the same league**.
  - **Gold farming:** Mass-ID rare drops from high-tier maps via The Hooded One (`Ctrl + Click`) and vendor them; skip white items. For raw map Gold + XP, stack **`Breach Tablet`** (`Uses Remaining: Min 8`) with **`Map has #% increased number of Rare Monsters`** / `Breaches spawn an additional Rare Monster` / `Pack Size` / `Gold found` (Gold scales off Rare monster density, not plain `+Gold%` on empty maps). For huge instant Gold (`500k–2M+`), join **`Castaway`** Unique Map runs (verify 5–6 player party + open portals before paying per-map). `Omen of Bartering` (~7 Ex) is highly random/volatile (can roll below 1× or multi-×; tedious vs. `Castaway`/Breach).
  - **In-Game Trade Logs, Chat & Death Summary QoL:** Merchant Tab *sales* appear in **Ange → `Manage Shop` → `History`** (and `pathofexile.com/trade2` History); PoE2 keeps no built-in receipt for Instant Buy *purchases* or face-to-face trades (`logs/Client.txt` only). Link items in chat with `Enter` → **`Ctrl + Alt + Left-Click`**. Switch chat channels with `/global <n>` or `/trade <n>` (`820`/`821` for sharing/carries; `J` for Public Parties); press `H` → `Challenges` for league challenge MTX and `K` for Cosmetics. **Death Summary** has no reopen hotkey or history after clicking Resurrect—always hover over the **Attackers** ring (and check solid vs. hatched killing-blow bars) *before* resurrecting.
  - **Core Patch 1.0 Combat Formulas (`CalcDefence.lua` / `CalcOffence.lua`):**
    - **Armour:** `DR = Armour / (Armour + 10 × Hit)` — need **`10×` the hit size in Armour** for `50%` DR. The character sheet `%` only estimates against a tiny white-mob hit; big boss slams punch through raw Armour (invest in Max Life, Runic Ward, Guard, MoM, or flat `%` PDR for one-shots). **`Armour also applies to Elemental Damage` calculates *before* Resistances**, and Armour does `0%` against Physical DoTs (Bleed / Corrupted Blood).
    - **Accuracy & Distance Falloff:** Press `G` → click **`>`** next to an attack skill to see raw Accuracy + Estimated Chance to Hit at **2m / 5m / 9m**. Normal skills lose up to `-90%` Accuracy linearly from `2m` to `9m` (`Sunder`'s `20%` quality halves that to `-45%`). Hitting **100%** requires `Adjusted Accuracy ≥ 1.2 × Monster Evasion` (`~1,200` for Lvl 80–82 monsters).
  - **Junk Uniques & Jewels:** Disenchant 1-Regal trash uniques for **Chance Shards** (`10 = 1 Orb of Chance`). Use the Act 3 **Reforging Bench** (3-to-1) on unwanted uncorrupted Jewels.
  - **Season-End Eternal/Standard Realm Value Preservation:** Raw Divine Orbs inflate in Standard every league and Rare gear gets power-crept; park retiring wealth in **league-exclusive high-tier crafting currencies** (potential legacy/nerf moonshots), **scarce consumable endgame socketables/crafting sinks** (`Fracturing Orbs`, top Runes), and **uncorrupted league-exclusive Pinnacle uniques**—plus finish any close permanent **League Challenge MTX** (`H` → `Challenges`) before retiring.
  - **ToS Compliance:** Only use read-only/offline helpers (PoB2, Exiled Exchange 2, NeverSink filters); never use automation, multi-action macros, or memory reading.
