---
name: poe2-titan-slam-warrior
description: >-
  Path of Exile 2 (Patch 1.0) Slam Warrior (Titan) build guide: verified skill
  and support interactions (Sunder, Anchor Drop, Hammer of the Gods, Boneshatter,
  Seismic Cry, Heralds, Time of Need), Runeforged Tidebreaker + Polcirkeln loop,
  endgame socketables/jewels/charms, dual-set weapon swap, and campaign tips.
---

# PoE2 Slam Warrior (Titan) Build Guide

## 1. Verified Patch 1.0 Mechanics (Anti-Stale-EA Guardrails)
- **`Sunder` (`act_str.lua`):** Tagged `Attack, Hit, Area, Melee, Slam, CreatesFissure` with `cannot_break_armour` and `+0.7s` `additionalAttackTime`.
  - **NO auto-crit in 1.0:** Hitting Fully Broken Armour applies **Sundered Armour** (`+25%` additional increased Physical damage taken) instead of guaranteed Crits. **Do NOT invest in Critical Damage Bonus** on Anoints or Ruby Jewels!
- **Attack Speed Scaling (`CalcOffence.lua`):**
  - *Local weapon* attack speed only speeds up weapon swing time (not Sunder's `+0.7s` windup).
  - **Global `increased Attack Speed`** (Gloves `14–16%`, `Idol of Sirrius` `+8%`, `Onslaught` `+20%`) **divides Sunder's ENTIRE attack time (base + `+0.7s`)**—giving genuine `~12–14%` MORE DPS and faster dodge recovery with **zero** extra Mana cost!
- **All 4 Core Skills Are `Melee`:** `Sunder`, `Anchor Drop`, `Hammer of the Gods`, and `Boneshatter` all carry the `Melee`, `Attack`, `Area`, and `Mace` tags—`Melee Damage`, `Damage with Maces`, `Attack Damage`, `Global Physical Damage`, and `Gain 1 Rage on Melee Hit` work at 100% on all four!
- **`Brutality` 1.0 Tiers:** `Brutality I` (`+25%` Gain as Extra Phys, `50% less` Ele), `Brutality II` (`+30%` Gain as Extra Phys, `50% less` Ele), `Pure Brutality` (`30% more` Phys, no Ele/Chaos). BiS on pure-Phys Slams (`Tidebreaker` + `Seismic Cry`), boosting Physical Leech, Stun Buildup (`+50%` vs. Ele), and `Herald of Ash` overkill burns! (Only avoid `Pure Brutality` if actively scaling Fire-as-extra buffs like `Infernal Cry` / `Molten Forge`.)
- **`Devastate` removed in 1.0:** Use `Armour Break II/III` on a non-Sunder hit if scaling Armour Break. Drop `Scavenged Plating` if clearing primarily with Sunder (`cannot_break_armour`).
- **Titan Ascendancy Notes:**
  - `Ancestral Empowerment` already boosts every 2nd slam—do **not** slot `Fist of War`.
  - `Hulking Form` (`+50%` effect of Small Passives) makes small Armour/Damage/Attribute nodes high value.
  - Do **not** allocate `Crushing Impacts` while leveling with `Boneshatter` (auto-stuns primed mobs and breaks the combo).
- **`Giant's Blood` Keystone (1.0 Nerf):** Wield 2H Maces in one hand at **3× weapon attribute requirements** AND **inherent Strength Life is halved** (`+1` Life/Str instead of `+2`). Never take during campaign/early maps; only consider in late endgame if a Block/Life shield outweighs losing `500+` base Life.
- **Anti-Sprint-Stun (`Unwavering Stance`):** `Cannot be Light Stunned` (zero interrupted slam windups!) + `Hits while Sprinting only cause 35% Heavy Stun buildup` (trade-off: Sprint bonus MS halved). *(Note: `Running Assault` is Pathfinder Ascendancy only, not on the main tree!)*

## 2. Campaign & Progression Playbook
- **`Boneshatter` Primer Fix:** Socket **`Brink I`** into `Leap Slam` / `Rolling Slam` (`+30%` stun buildup, caps below 100% so it never over-stuns). Keep `Leap Slam` at low gem level so it stays cheap and doesn't one-shot white packs before `Boneshatter`.
- **`The Empty Roar` (Act 2–3):** `Mace Strike + Boneshatter` outpaces `Leap Slam` spam; use `Leap Slam` as a 1-tap gap closer.
- **`Molten Forge` Double-Dip:** Hitting boss + anvil in the same AoE triggers extra shockwaves (best on bosses; ignores `Brink` on packs).
- **Skill Scaling:** `+1` Melee Skill Level ≈ `~6.5–8%` MORE damage and `+9–10%` Mana cost. Early game (~110 avg hit), Flat Phys on gloves/rings rivals `+2 Melee` with zero Mana hike; late game (`500+` avg hit), `+Melee Skills` vastly outperforms Flat Phys (`Adds 12–20 Phys` is only `~3%` DPS on `Tidebreaker`!).
- **Act 3 Permanent Quest Choice:** **Venom Draught of the Veil** (`+30%` Elemental Ailment Threshold).
- **Act 3 Chimeral Wetlands (Green Spiked Skull):** `Xyclucian, the Chimera` drops the quest `Chimeral Inscribed Ultimatum` for 2nd Ascendancy (best at lvl 38–40+).

## 3. Endgame Build Loop: `Runeforged Tidebreaker` + `Polcirkeln` + Heralds
- **Weapon (`Runeforged Tidebreaker` — `Runeforged Pointed Maul`, req lvl 65):**
  - `140–180%` Phys (`~580` pDPS w/ 20% qual + 2× Greater Iron Runes), `+2–3` Melee Skills, `+20–30` Int, `150–200%` Stun Buildup, `All Damage Contributes to Chill`, `Strikes deal Splash Damage`, and **Triggered `Anchor Drop`** on Rare/Unique Heavy Stun. No higher `Runemastered` tier exists.
  - **Mandatory Base Rule:** Always buy **`ilvl 78–82+`** (for Lvl 18–20 `Anchor Drop`) + `+3` Melee + `170%+` Phys. Self-Runeforging an uncorrupted base (~10c) crushes inflated finished Trade listings.
- **Shatter Clear Loop:** `Tidebreaker` Chill + **`Polcirkeln`** (`Sapphire Ring`, `20–30%` Cold — chilled enemies shatter as Frozen) + **`Herald of Ice`** (do **NOT** use `Elemental Focus` so Hop-2 chills continue chaining shatters!).
- **Recommended Endgame Links & `20%` Gem Quality Priority (`act_str.lua`):**
  - **`Sunder` (6L, `20%` Qual = `-50%` Accuracy range penalty!):** `Brutality II`, `Heft`, `Aftershock II`, `Heavy Swing`, `Rapid Attacks II` *(offsets Heavy Swing speed and cuts Mana cost vs. Magnified Area II; Lvl 19 → 20 is `+7.8%` MORE, Lvl 20 → 21 is `+7.7%` MORE—`+16.1%` total!)*.
  - **`Anchor Drop` (6L — Triggered, 0 Mana):** `Brutality II`, `Deliberation`, `Concentrated Area`, `Heavy Swing`, `Heft` *(~`3.23×` total, zero speed/move penalties, 100% distance-independent—skip `Close Combat`, which measures distance from player, not anchor!)*.
  - **`Seismic Cry` (5L, `20%` Qual = `+10%` MORE Slam Aftershock Damage!):** `Astral Projection` *(hits distant stunned bosses)*, `Tireless`, `Raging Cry`, `Cooldown Recovery II`. *(Do **NOT** level `Seismic Cry` to 20—its Empower bonus & `8s` CD don't scale, only its Mana cost increases!)*
  - **`Hammer of the Gods` (5L):** `Brutality II`, `Heavy Swing`, `Aftershock II`, `Heft` *(or `Concentrated Area`; Lvl 19 → 20 is only `+3.3%` MORE)*.
  - **`Boneshatter` (5L):** `Brutality II`, `Impact Shockwave`, `Close Combat II`, `Heft`.
  - **`Leap Slam` (3L–4L Utility — skip 6-linking!):** Built-in `+0.65s` `additionalAttackTime` means Sprinting beats it on flat ground; use **`Frantic Rapid Attacks`** (`+35%` AS, same family as `Rapid Attacks`) + **`Holy Descent`** (Consecrated Ground on landing) + **`Rage III`** (`+10%` AS below max Rage + `5` Rage on hit) for snappy gap-hopping and boss openers. Do not level to 20 (only adds Mana cost).
- **Spirit Setup (`~140–148` Spirit):**
  - **`Purity of Lightning`** (`0` Spirit via Belt grant if available).
  - **`Herald of Ice`** (`30` Spirit; `20%` Qual = `+0.4m` radius; `50%` Dex / `50%` Int): `Magnified Area II`, `Elemental Armament II`, `Cold Attunement`, `Cold Mastery`.
  - **`Herald of Ash`** (`30` Spirit + `10` `Precision I` + `10` `Herbalism I` [or `20` `Precision II`]; pure Str): `Precision I` + `Herbalism I` (if `Precision I` + `Nimble Strength` already hits `100/100/99%` Accuracy!), `Magnified Area II`, `Searing Flame` / `Wildfire` / `Fiery Death`. *(Base overkill fire is **unscalable** and already has **`always_ignite`**—skip hit-damage supports, `Flammability Magnitude`, and Lvl 20 upgrades [+1% only]!)*
  - **`Time of Need`** (`30` Spirit; `20%` Qual = `+40` heal; `75%` Str / `25%` Int): **`Cooldown Recovery II`** *(changed to Cooldown in 1.0—`Compressed Duration` is invalid! Scales hugely: `166` heal at Lvl 10 → `500` at Lvl 18 → `628` at Lvl 20!)*.
  - **`Overwhelming Presence`** (`30` Spirit; `20%` Qual = `+15%` Aura Effect; pure Str): faster Heavy Stuns → more `Anchor Drop`s.
- **Exact Spirit Gem Stat Requirements (`CalcTools.lua`):**
  - **Lvl 12** (Char 46): `Herald of Ice` `46 Dex / 46 Int` · `Time of Need` `64 Str / 26 Int`
  - **Lvl 17** (Char 72): `Ash/Overwhelming` `126 Str` · `Time of Need` `98 Str / 39 Int` · `Herald of Ice` `70 Dex / 70 Int`
  - **Lvl 18** (Char 78): `Ash/Overwhelming` `136 Str` · `Time of Need` `106 Str / 42 Int`
  - **Lvl 19** (Char 84): `Ash/Overwhelming` `147 Str` · `Time of Need` `114 Str / 45 Int`
  - **Lvl 20** (Char 90): `Ash/Overwhelming` `157 Str` · `Time of Need` `122 Str / 48 Int`

## 4. Endgame Defenses, Gear Slot Jobs, Socketables, Jewels & Charms
- **Defensive Pillars (20–30 Room Trial of Chaos):**
  1. **All 4 Resists `75%+` Capped** (`Fire / Cold / Light / Chaos`).
  2. **High Armour + `~100%+` `Armour also applies to Elemental Damage`** (Chest, Helm, Boots, Tree).
  3. **Permanent Freeze Immunity:** `Cannot be Frozen` on Boots (frees `Thawing Charm`!).
  4. **Corrupted Blood Defense:** Life Flask bleed/CB suffixes have `weightVal = 0` in PoE2, `Staunching Charm` ignores CB, and CB-immune jewels cost `6+ Div` with dead mods → solve cleanly via **`Emergency Cork`** Anoint (`Despair + Greed + Ire`) + `Bubbling Ultimate Life Flask of the Sylvan` + Belt flask sustain!
- **Optimal Slot Job Split (`ModItem.lua`):**
  - **Gloves (Pure Str):** Hold **both** `Phys Life Leech` (`7–9.9%`) + `Phys Mana Leech` (`7–8.9%`) + **T1 `14–16%` Attack Speed** (or `+2 Melee Skills` / `Arm-to-Ele`) + `120–159` Life.
  - **Ring 2:** Rings **cannot** roll Attack Speed, MS, `+Melee`, or Arm-to-Ele → dedicate all 3 Ring Suffixes (+ implicit / Abyssal Desecrated `Ele+Chaos` hybrid!) to capping resists so **Boots & Gloves sockets stay 100% free**!
  - **Amulet:** Skip the overpriced `+3 Melee` tax unless multi-Divine rich; prioritize **`+40–50` Spirit + `% Armour` + `Life` + `Chaos/Ele Res`**, Anoint **`Emergency Cork`**.
- **Best Endgame Socketables (`ModRunes.lua` — far stronger than `+18%` local Armour!):**
  - **Boots:** **`Farrul's Rune of the Chase`** (`+5%` MS → turns `30%` MS boots into `35%` MS!) or `Soul Core of Xopec` (`+2%` Max Light Res).
  - **Gloves:** **`Idol of Sirrius`** (`+8%` Attack Speed!) or `Soul Core of Puhuarte` (`+2%` Max Fire Res) / `Boar Idol`.
  - **Body Armour (2 sockets):** **`Soul Core of Jiquani`** (`+5%` max Life) + **`Soul Core of Ticaba`** (`-50%` enemy Crit Bonus!) *(alt: `Warding Rune of Heart` `+5% Life as Runic Ward`, `Panther Idol` `+10% Arm-to-Chaos`; luxury: `Emergent Possibility`, `Tecrod's Gaze`)*.
  - **Helmet:** **`Carved Mischief`** (`+10%` max Life Guard for 4s on Savage Hit, *Ancient Augment*) or `Bear Idol` (`+10%` AoE) / `Soul Core of Tzamoto` (`+2%` Max Cold Res) / `Estazunti's` (`10%` Recoup) *(luxury: `Tzamoto's Ferocity` `+4 Max Rage`, `Emergent Vigour`)*.
  - **2H Mace Weapon Socketables (`ModRunes.lua` — watch `Bonded` trap!):**
    - **`Bonded`** lines (such as `Bonded: +1 to Level of all Attack Skills` on `Farrul's Rune of the Hunt`) **ONLY activate for Shaman/Druid (`Wisdom of the Maji`)—Titan does NOT get them!**
    - **Non-Bonded Ranking for Titan:** `Legacy of Hrimnor's Hymn` (`+40%` Surpassing Aftershock, `~+17%` net MORE DPS, max 1 Legacy) > `Jiquani's Soul Core of Quaking` (`+1` to all Slam Skill Gems, `~+7.5–8.5%` MORE DPS, `+9%` Mana cost) ≈ `Greater Rune of Alacrity` (`8%` Global Skill Speed, `~+7–8%` MORE DPS, zero Mana hike) > `Ancient Rune of the Titan` (`10%` Surpassing Aftershock) / `Farrul's Rune of the Hunt` (`50%` inc Attack Dmg vs. Rare/Unique, `~0.6c`) > `Greater Iron Rune` (`+18%` local Phys, `+5.8%` MORE DPS to everything, best cheap default).
  - **Best `Aldur's Legacy` (max 1):** **`Legacy of Hrimnor's Hymn`** (2H Mace: `+40%` Surpassing Aftershock ≈ `+17%` true MORE DPS on Sunder/Hammer), **`Legacy of Blackbraid`** (Chest: `+50%` Arm-to-Ele), **`Legacy of Trampletoe`** (Boots: `10%` Overkill explode), **`Legacy of Horns of Brynden`** (Helm: `+1 Rage/hit + 1% Arm/Rage`). *(Skip `Legacy of Facebreaker` unless Str-stacking `1,000+` Str.)*
- **Jewels (`ModJewel.lua` & `ModCorrupted.lua`):**
  - Normal rare Jewels do **not** roll flat Ele Res in PoE2—use **Corrupted Ruby Jewels** with **`+(5–10)%` Fire/Cold/Light Res Corrupted Implicit** to bridge tight resist caps cheaply!
  - **Best Ruby Mods:** `(12–18)%` Armour, `Mace / Melee / Attack / Global Phys Damage`, `Gain 1 Rage on Melee Hit`, `+1% Max Fire Res`, `(16–24)%` Stun Buildup with Maces, `Life Leeched`, `Stun Threshold`, `AoE`, `+Max Rage`, `Empowered Attack Damage`.
  - **Dead Ruby Mods:** `Crit Damage Bonus`, `Fire/Ele Damage`, `Fire Pen`, `Ignite`, `Bleeding`, `Flammability Magnitude`, `vs. Broken Armour`. *(Attack Speed `2–4%` & MS `1–2%` roll on Emeralds.)*
- **Best Unique Charms (`Uniques/flask.lua`):**
  - **`The Black Cat`** (Grounding: Shock immunity + Unlucky enemy Lightning hits), **`The Fall of the Axe`** (Silver: Slow immunity + **Onslaught**), **`Sanguis Heroum`** (Staunching: Bleed immunity + `0.15–0.20` charges/s + **Consecrated Ground** `5%` Life Regen/s & `50%` less Curse effect — best replacement for `Emergency Cork` bleed removal once CB is solved on tree!), **`Ngamahu's Chosen`** (Ruby: instant Max Rage on Fire hit), **`For Utopia`** (Stone: `200%` Armour on Stun — skip w/ `Unwavering Stance`), **`Arakaali's Gift`** (Antidote: Poison immunity + Life/Mana recovery), **`Rite of Passage`** (Golden: Azmeri Spirit luxury). *(Skip `Valako's Roar`—Frenzy Charges do nothing passively!)*
- **High-Value Patch 1.0 Passive Tree Pathing & Traps (Titan `Hulking Form`):**
  - **Free Aftershock inside `Split the Earth`:** Enter the `Split the Earth` / `Skullcrusher` rectangle via the **bottom `2× Mace Aftershock Chance` small nodes (`+24%` Surpassing Aftershock w/ HF)** rather than the top `2× Mace Stun Buildup` nodes—same point count, huge free boss DPS!
  - **S-Tier High-Efficiency Clusters:** **`Giants Bellow`** (`3` pts off `Vocal Empowerment` = `+25%` Surpassing Aftershock w/ HF, zero travel!), **`Tempered Defences`** (`4` pts = `+70%` Armour + `+37.5%` Arm-to-Ele w/ HF, zero travel!), **`For Justice` + `For Battle`** (triggers natively on every 2nd Slam via Titan's `Ancestral Empowerment` → permanent Onslaught mapping + `13%` Intimidate on bosses!), **`Fissure Damage` (`3× 18% = +54%` Sunder dmg w/ HF) → `Despoliation` → Jewel Socket (`39047`, `5` pts total)**, **`Behemoth`** (`3%` Max Life + `10%` Aftershock), **`Goring`** (`+4.5%` inc Max Life + `44%` Leech).
  - **Amulet Anoint Upgrade (`Vampiric Transfusion` → `Chakra of Thought`):** Taking `Vampiric Transfusion` (`4` pts: `18%` Phys + `60%` reduced CB drain + `1%` Life Regen + `2%`/s CB removal) plus **`Sanguis Heroum`** Bleed charm frees your Amulet Anoint from `Emergency Cork` → **`Chakra of Thought`** (`Fear + Disgust + Guilt`: **`+15%` Global Attack Speed while not on Low Mana** + `8%` Damage taken from Mana before Life!).
  - **Keep vs. Skip Traps:** **Keep `Crushing Verdict` & `Singular Purpose`** (PoE2's compact `~350–450%` increased-damage pool makes their `70–86%` inc dmg beat their `-5%` AS penalty by `+8–11%` net DPS!) and **keep `Nimble Strength`** on low-Dex Titans (`100/100/99%` hit chance w/ `Precision I`). **Skip `Cranial Impact`/`Heavy Contact`** (Endurance Charges do nothing passively without a spender; Heavy-Stun Cull is dead on bosses), **skip `Brute Strength`** unless stacking `800+` Str (`~250` Str = only `16%` dmg + `-10%` Mana!), and skip `Battle Trance` if bosses starting at `0` Rage are your bottleneck.
- **Late-Endgame Bossing Ceiling — Dual-Set Weapon Swap (`Set I` + `Set II`):**
  - A `~50–100 Div` Rare **`+5 Melee`** **`Massive Greathammer`** or **`Tawhoan Greatclub`** (`Warcries Empower an additional Attack`, `~825+` avg hit / `900–1,130` pDPS) roughly **doubles (`~2.0×`)** raw `Sunder` / `Hammer` DPS over `Runeforged Tidebreaker`.
  - **Best of both worlds:** Clear on **Set I (`Tidebreaker`)** to keep `Polcirkeln` shatters + `198%` Stun, then tap `X` on bosses to swap to **Set II (Rare `+5` Mace + `24` single-target Weapon Set Passives)**! *(Make sure 4 of your Set II travel nodes are `+5 Int` to offset losing `Tidebreaker`'s `+23` Int so `Time of Need` stays active!)*
