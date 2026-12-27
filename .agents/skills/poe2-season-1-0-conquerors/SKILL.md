---
name: poe2-season-1-0-conquerors
description: >-
  Path of Exile 2 Patch 1.0 / 1.0.1 (Conquerors of Wraeclast) seasonal mechanics,
  economy sleepers, Verisium Runeforging, Aldur's Legacy arbitrage, Trial of Chaos
  (20-30 room pushes, Double Down wager bug, Trialmaster Fates), Withered Willow
  anointing, and Acts 1-6 24/24 campaign passive checklist. Use for 1.0-specific
  mechanics and league economy questions.
---

# PoE2 Patch 1.0 / 1.0.1 — Conquerors of Wraeclast Guide

> **Always verify Patch 1.0 details:** Never rely on Early Access (0.1–0.4) assumptions—many mechanics, gem interactions, drop pools, and Chance bases changed in 1.0.

## 1. Verisium Runeforging & Runic Ward (Patch 1.0)
- **Unique Runeforging (`Base → Runeforged → Runemastered`):**
  - Upgrades low-level uniques at the Forgemaster's Bench using Refined Verisium + Expedition boss Crests (`type=Verisium` on `poe.ninja`).
  - **Endgame Self-Runeforging Arbitrage:** Always price-check `uncorrupted high-ilvl/high-roll base unique + Verisium + Boss Crest` on Ange vs. finished Runeforged listings on Trade. Finished copies often carry huge markups (e.g., self-Runeforging an `ilvl 79+` `Runeforged Tidebreaker` for ~10c vs. 1–2+ Div on Trade). **Gold-tax caveat:** Buying bulk Verisium on Ange costs **`~100k` Gold per craft**—great for making 1 personal weapon, **bad** for spamming Vaal-3-socket attempts when low on Gold!
  - **Guardrails:** Corrupted uniques **cannot** be Runeforged. Item-granted skill levels scale off **`Item Level`**—buy `ilvl 78–82+` bases. Never recommend multi-Chaos Runeforged uniques for casual campaign leveling when 1–2 Exalt rares beat them.
- **Non-Unique Runic Ward Forging (`Verisium Anvil`):**
  - Converts non-unique Armour into a `Runeforged` base granting **Runic Ward** (verified `CalcDefence.lua` + `poe2db`: sits **after Life** at `1 HP`, never chipped upfront while Leech/Regen sustain Life, regens `5%/s`, and protects against **hits** only—not non-hit DoTs).
  - **Verified `≤ Level 55` pure-upside cutoff checks Base Required Level, NOT Item Level** (e.g., an ilvl 60 / Req Lvl 54 `Colosseum Plate` kept 100% of its Armour and gained free Runic Ward with all mods/runes intact).
  - For **Req Lvl 56+ endgame Armour**, Runeforging trades `~10–20%` local Armour for large flat Runic Ward—**mathematically a strict net one-shot Max-Hit upgrade across Phys (`+9%`), Ele (`+12%`), and Chaos (`+17%`)** on `~20k`-Armour Leech builds (because losing `3k` Armour barely changes mitigation on a `5k` boss slam, whereas `+500+` flat Ward never decays vs. big hits!). Efficiency order by Ward-per-Armour-lost: **Boots > Helm > Gloves > Body** (only trade-off is lower displayed Armour on Body if planning to resell).

## 2. `Aldur's Legacy` & Pre-Extracted `Legacy of ...` Runes
- **How it works:** Socket **`Aldur's Legacy`** directly into an empty Augment Socket on an uncorrupted **Kalguuran or Ezomyte Unique** → permanently destroys the unique and produces a preset **`Socket-bound`** **`Legacy of [Unique]`** rune (max **1** `Aldur's Legacy` rune equipped per character; locked to the original item class; you cannot choose which mod is extracted).
- **Huge Market Arbitrage:**
  - Blank **`Aldur's Legacy`** trades on **Ange (`Runes`)** at `~88–140 Divines` (setting the price ceiling for ultra-meta Legacies like **`Legacy of Blackbraid`** at `~150 Div`).
  - Pre-extracted off-meta / mid-demand Legacies trade on the **Item Trade Market** at massive discounts (e.g., `Legacy of Hrimnor's Hymn` ~`23 Div`, `Legacy of Horns of Brynden` ~`12 Div`, `Legacy of Facebreaker` ~`1 Div`). Always search `Legacy of ...` on Trade before assuming it costs `140 Div`!
  - **Warning:** `Legacy of ...` runes are **`Socket-bound`**—once socketed, they can never be removed (overwriting destroys them).

## 3. Trial of Chaos (Patch 1.0 Overhaul: 10 / 20 / 30 Rooms & Trialmaster)
- **Leave & Resume Safely:** Progress saves to your character at the **Temple of Chaos Altar** (not a 15-minute instance timer). You can log out for hours/overnight **between rooms** (after finishing a room, before starting the next) and resume right where you left off.
- **Continuing (Rooms 11–20 / 21–30) & Wagers:**
  - Keeps your pending loot pot at risk (death wipes uncollected rewards) while ramping **Item Rarity & reward tiers** on the *upcoming* 10 rooms. It does **not** automatically double your previous 10 rooms' rewards.
  - **`Wager of the Present` / `Wager of the Future`:** Only double **Currency Items** (Orbs: Divines, Chaos, Exalts, Vaals, etc.)—they **never** double **Soul Cores** (Socketables/Augments) or gear! `Present` acts retroactively on your entire uncollected pot (stacks `2× → 4×` if taken twice, at `+1 Tier` to all active mods each time); `Future` applies only to upcoming offered currency rooms.
  - **`Wager of Rerolling` (Currency vs. Soul Core variants):** Upgrades 2 existing non-maxed mods by `+1 Tier` and rerolls **only the named type** (`"pending Currency item rewards"` leaves all Soul Cores untouched!). **Verified Patch 1.0 Exact Mechanic (`88 → 88` orb proof):** `Wager of Rerolling` **preserves the EXACT total pending orb count (`1-for-1`)** and re-rolls every single pending orb at your **current accumulated Trial Rarity**! (Live Room 30 proof: `88` pending orbs [`28 Ex, 31c (incl. Room 10–20 20c Double Down), 11 Regal, 9 Alch, 7 Vaal, 1 Scouring, 1 Div`] rerolled into **exact `88` orbs** [`34 Ex, 9c, 12 Regal, 15 Alch, 9 Vaal, 5 Greater Ex, 4 Div`] — **`~+3+ Div` net gain** — while the Room 20–30 Double Down paid out separately as `20c` on boss kill, plus `1 Greater Regal` from Room 30, and all Soul Cores stayed untouched.) **Huge implication:** High-quantity cheap Room 10 Double Downs (e.g., `20 Ex → 40` pending orbs) feed extra `1-for-1` orb rolls into a late-run Room 25–30 `Wager of Rerolling` at peak Rarity! Still avoid taking it with `3+` Divines already locked in or if `+1 Tier` on 2 mods would brick the boss.
  - **Never take the Random Mod early** if planning a 20–30 room push—rolling `-15%` Max Res, `Ruin`, `Petrification`, or severe Recovery reduction kills deep-run safety.
  - **Survival Rooms (verified 1.0):** Killing monsters **actively speeds up the countdown timer**—clear packs for much faster rooms/hr (only kite/hide in a corner on sketchy deep rooms if surviving rippy mods matters more than speed).
- **Double Down Currency Wager (Room 10 / 20 Checkpoints):**
  - Separate side bet where the Trialmaster randomly rolls a currency + stack (`20 Exalts`, `10 Chaos`, `3 Perfect Exalts`, `Divines`, etc.). Finishing the next 10 rooms drops **2× that exact wager**.
  - **Safe Lobby Pause & Buy Trick:** If you're short on the requested Double Down currency (e.g. `1/3 Perfect Exalted Orbs`), pull any partial stack back out of the `Temple Offering` slot (do **NOT** click `CONTINUE` or the red cancel button), **Waypoint** to Hideout → buy the remaining orbs on Ange → **Waypoint** back to `The Temple of Chaos` (use Waypoint rather than Portal to avoid `"can't join trial in progress"`). Your paused run and exact Double Down offer remain saved at the Altar.
  - **CRITICAL UI WARNING:** The wager slot **EATS any overflow** if you drop a full stack instead of splitting! (E.g., putting `7/3` Orbs of Chance only pays out `6`—deleting the extra 4!) **Always `Shift + Click` the exact wager amount.**
  - **Cash-Out Discipline:** If a high-value Room 10→20 Double Down (e.g., `3 → 6 Perfect Exalted Orbs`, `~12 Div`) already locks in a massive payout at Room 20, cash out at 20 instead of risking `12+ Div` (including your own stake) against a freak Rooms 21–30 `Storm Strider` burst.
- **Trialmaster Pinnacle Boss & Fates (`Cowardly`, `Deadly`, `Victorious`):**
  - **Zero risk to Trial loot if done in order:** Claim and pick up all Room 10/20 Trial of Chaos loot **FIRST**, then insert the 3 Fates into the Trialmaster door—only the 3 Fates are risked (don't fight him after a run with brutal afflictions).
  - **Economy (Sell vs. Run):** 4th Ascendancy carries and `The Adorned` gamblers bid Fate sets up so ~8/10 solo kills lose money (`Glimpse of Chaos` / `Zerphi's Genesis`). **Sell Fates on Ange** for steady profit; only run an occasional self-found set as a fun `The Adorned` / `Mahuxotl's` / `Hateforge` lottery ticket.

## 4. Amulet Anointing, Conquerors Mechanics & Patch 1.0.1 Highlights
- **Amulet Anointing (Instilling):** Uses **3 Liquid Emotions** (renamed from Distilled Emotions; `poe.ninja` `type=Delirium`). Unlocked in Endgame via **The Withered Willow**: enter a Delirium Mirror in a map → complete *"Strange Reflection"* (free Elder Madox) → visit The Withered Willow → kill **5 Map Bosses while Delirium fog is active** → unlocks the **Decanter of Madness**.
- **Conquerors of Wraeclast League Mechanics (League-Exclusive vs. Core):**
  - **League-Exclusive (highest risk of going legacy / nerfed next season):** **Forgemarks** multi-Fracture crafting & Sanguar/Crimson Wildwood items (`Sanguar Oil/Resin`, `Auric Gold`, `Sovereign Iron`, `Undying Hide`, `Bloodvials`, `Essence of the Sanguar`, `Bloodbound Essence`), Conquerors Stronghold / Army / **Sevira, Sovereign of Silas** drops (`Goldshaper`, `Bat Idol`), and seasonal Challenge MTX (`H` → Challenges). *(Expedition, Verisium Runeforging, `Aldur's Legacy`, Trial of Chaos, Breach, Delirium, Ritual, and Atziri's Temple are core systems.)*
  - **Green Flags:** Optional encounters unlocking troop types for Varric's army (no permanent character stats). Clear ones on your path; skip full-clearing dead ends.
  - **Patch 1.0.1 changes:** Added `Enriched Crimson` / `Bloodstone Amulets`; removed Mausoleum slog before **Sevira, Sovereign of Silas** and buffed her to Pinnacle loot + unlimited revives + **Corrupted Blood** skills; overhauled Sanguar Essences (`Essence of the Sanguar`, `Bloodbound Essence`, `Bat Idol`, `Goldshaper` mace); rounded up Tablet effect reductions.
- **Patch 1.0 Expedition & Verisium Farming:**
  - Start with cheap `1–2c` Tablets while unlocking your Expedition Atlas tree (`Sown Seeds` first for `+50%` Logbook drops → Grand Expeditions; `Strategic Advantage → Speed` for faster blasts) before paying `15c+` for top-roll **`+(30–40)% Surpassing chance to contain an additional Verisium Remnant`** Tablets.
  - **Remnants apply FORWARD** (hit `Verisium Remnants`, `Quantity/Rarity`, and `Runic Monsters` on blasts 1–2, then sweep giant skulls on sticks). **Always read yellow immunity lines** (never detonate `Immune to Physical Damage` on pure-Phys builds!).
  - **Runeshape Combinations Value Tiers (`poe.ninja` `Verisium` + `Runes`, since `Ctrl + D` doesn't work in the menu):**
    - **Alloys:** **S-Tier:** `Celestial Alloy` (~`0.52 Div` / `13c`) >> `Transcendent` (~`4.7c`), `The Runefather's` (~`4.5c`), `Sovereign` (~`3.5c`). **A-Tier:** `The Runebinder's` (~`2.4c`), `Protective` (~`2.2c`), `Runic` (~`1.5c` — great at `2×`), `Prismatic` (~`1.5c`), `Adaptive` (~`1.2c`). **Skip:** `Expansive`, `Mystic`, `Cyclonic`, `Swift` (~`0.3–0.5c`). *(Also `Olroth's Crest of the Sun` ~`2.1c`, `Liquid Verisium` ~`1.3c`.)*
    - **Runes:**
      - **Mega Jackpots (`5–162 Div`):** `Aldur's Legacy` (`~162 Div`), `Emergent Vigour` (`~13 Div`), `Emergent Protection` (`~10.4 Div`), `Emergent Possibility` (`~5.3 Div`) *(watch trap: `Emergent Instinct` is only `~7.5 Ex`!)*.
      - **Multi-Divine (`1.5–3.4 Div`):** `Greater Rune of Alacrity` (`~3.4 Div`), **ANY `Perfect ... Rune`** (`1.5–2.2 Div`), `Astrid's Creativity` (`~1.6 Div`).
      - **S-Tier (`8.8–17.3c` / `0.38–0.74 Div`):** `Serle's Triumph` (`17c`), `Masterwork Rune` (`12.6c`), `Cadigan's Epiphany` (`12.5c`), `Greater Rune of Leadership` (`12.5c`), `Uhtred's Sidereus` (`11c`), `Katla's Gloom` (`8.9c`), `Kolr's Hunt` (`8.8c`).
      - **A-Tier (`2–4.6c`):** `Greater Rune of Nobility`, `Vorana's Carnage`, `Farrul's Rune of the Chase`, `Rune of Renown`, `Rune of Foundations`, `Greater Rune of Tithing`, `Rune of Reach`, `Hedgewitch Assandra's`, `Medved's Tending`, `Betrayal of Aldur`.
      - **Skip / Bulk (`< 0.5c` / `0.5–7 Ex`):** Virtually ALL **`Warding Rune of ...`** (`Heart` maxes at `6 Ex`), virtually ALL **`Ancient Rune of ...`** (`Splinters` maxes at `7 Ex`), `Passion`/`Breath`/`Ire of Aldur`, `Thrud's Might`, and `Emergent Instinct`.
    - **Exclusive `Skill Level 20` Kalguuran Skill Gems (6-rune crafts):** Cannot be cut from Uncut Gems—check the in-game Trade Market (`Gem Level: Min 20`) before picking low-tier runes/alloys. Top meta demand: **`Wardbound Minions`**, **`Rain of Blades`**, **`Voltaic Barrier`**, **`Hollow Shell`** (`Explosive Transmutation` & `Animus Splinters` are niche).

## 5. Acts 1–6 Campaign `24/24` Weapon Set Passives Checklist
- Check top-right of the Passive Tree (`Weapon Set: 24/24`; `/passives` may print nothing or be filtered).
- **Most-missed no-`+`-icon culprits (stuck at `22/24`):**
  1. **Act 6 — Talk to Doryani** in `The Ziggurat Refuge` after the final boss (dialogue reward, no drop, no map `+`).
  2. **Act 6 — `Oriana's Dream`** (`Church of the Fractured`, unlocks via Hooded One after Asala/Doryani/Tavakai dreams).
  3. **Act 3 *Past* — `Sacrificial Heart`** (random drop in `Aggorat`/`Utzaal` → stab at Aggorat Altar; no `+` until drop).
  4. **Undiscovered `?` side zones** (e.g., Act 5 `Den of Pleasure` / Theater of Flesh; Act 2 `Keth` Kabala).
  5. **Unused `Book of Specialisation` / `Mist-shrouded Tome`** sitting in stash/inventory.
- **Full 12-Reward List (`+2` each):**
  - **Act 1:** The Crowbell *(Hunting Grounds)* · Una's Lute *(Ogham Farmlands → Una)*
  - **Act 2:** Kabala, Constrictor Queen *(Keth)* · Final Letter *(Deshar → Shambrin)*
  - **Act 3:** Mighty Silverfist *(Jungle Ruins)* · Sacrificial Heart *(Aggorat Past)*
  - **Act 4:** Dark Mists / Blind Beast *(Journey's End)* · Yama the White *(Halls of the Dead)*
  - **Act 5:** The Grand Arena *(Armando/Thrax)* · Theater of Flesh *(Den of Pleasure)*
  - **Act 6:** Oriana's Dream *(Church of the Fractured)* · Doryani turn-in *(Ziggurat Refuge)*

## 6. Patch 1.0 League Economy Sleepers & Traps
- **Reverse-Tier Arbitrage (Endgame flood vs. Campaign scarcity):**
  - **`Greater Iron Rune`** (Req Lvl 30, `+18%` Phys) is **~4× cheaper AND stronger** than Regular `Iron Rune` (`~4.4 Ex` vs. `~18 Ex`). Always buy `Greater` runes at lvl 30+ and sell Lesser/Regular Iron & Body Runes on Ange!
  - **`Greater Essence of Abrasion`** is far cheaper than **Regular/Lesser `Essence of Abrasion`** (twink crafters buy low-tier Abrasion—sell Lesser/Regular on Ange!).
- **Uncut Gem Price Spikes (`type=UncutGems`):**
  - **Uncut Spirit Gems:** **Lvl 8 (`~1–1.2 Div`**, drops in Act 2 Keth!) and **Lvl 14 (`~60 Ex`**, min tier for meta Spirit skills) spike massively; Lvl 4/9/15–16/19/20 also hold strong value while **Lvl 12–13 & 17–18** are dirt-cheap surplus tiers.
  - **Uncut Support (`Lvl 2–5`) & Skill Gems (`Lvl 1/5/7/8/11/19/20`):** Worth multiple Exalts (don't leave on the floor!); Lvl 18 Skill Gems are the cheap map floor.
- **Campaign Crafting Mats to Sell on Ange (Don't burn on leveling gear!):**
  - **Forgemarks:** Sell `Sanguar Oil`, `Vermilion Gold`, `Sanguar Resin` (checks `ilvl ≤ 35`, not req lvl!), and all endgame Forgemarks/Bloodvials. Only `Sanguar Thread`, `Crimson Iron`, and `Scarlet Hide` are ~1 Exalt.
  - **Abyss Bones:** Sell `Gnawed` (~6–12 Ex), `Preserved`, and `Ancient` bones.
  - **Basic Orbs:** Never burn `Greater` / `Perfect` Transmute, Augment, Regal, Chaos, or Exalted Orbs on campaign gear.
- **Ascendancy Entry Keys:** **3-Floor `Djinn Baryas` (`Area Level 60–74`)** cost `~100 Ex` because T11–T15 maps only drop 4-floor Baryas—skip buying them and run a cheap 10-trial lvl 75+ `Inscribed Ultimatum` + 3 Fates (zero Honour!) for 7th/8th Ascendancy.
- **Low-Tier Waystones (T1–T3):** T1 sells ~4–5 Ex, T2–T3 ~3 Ex; Doryani stocks limited batches per level-up and scales upward as you clear higher tiers.
- **White Chance-Orb Bases (NeverSink `1.0.1a`):** **`Heavy Belt`** (`Headhunter`), **`Utility Belt`** (`Mageblood` / `Cat O' Nine Tails` — requires **`ilvl 55+`**; use bare `Orb of Chance` and skip `Omen of Chance` on regular white bases since `Omen` only prevents poofing and costs far more than a plain base; `Ingenuity` is King in the Mists boss-only), **`Silver Charm`**, and Exceptional (`Quality >= 24%` or extra socket) whites. *(Unlike EA 0.1, `Astramentis` and `Dream Fragments` are cheap in 1.0, so white `Stellar Amulet` / `Sapphire Ring` are no longer big Chance bases.)*
- **Ignore Twink Showcase Listings:** Low-level bases inflated via ilvl-35 `Sanguar Resin` for dozens of Divines are twink flexes, not endgame upgrades.
