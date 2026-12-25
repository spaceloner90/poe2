# Path of Exile 2 Workspace Rules

This workspace supports playing and theorycrafting **Path of Exile 2 (Patch 1.0 – Conquerors of Wraeclast)**.

## Local Setup (Ignored Third-Party Tools)
These third-party tools live locally in the workspace root (excluded from git via `.gitignore`; see [README.md](README.md) for upstream links):
- **Path of Building 2 (Portable):** `PathOfBuilding-PoE2/Path of Building-PoE2.exe` — local Patch 1.0 game data under `PathOfBuilding-PoE2/Data/` and `Modules/` can be inspected directly as ground truth.
- **Exiled Exchange 2 (Portable):** `Exiled-Exchange-2/` — price-checking overlay (requires PoE2 in Windowed Fullscreen, default hotkey `Ctrl + D`).
- **NeverSink PoE2 Filters + Updater:** Cloned to `NeverSink-Filter-for-PoE2/` and copied to `%USERPROFILE%\Documents\My Games\Path of Exile 2` via `scripts/update-neversink-filters.ps1` (or double-click `scripts/update-filters.bat`; logs to `scripts/filter-update.log`).

## Knowledge Organization (4 Layers)
Keep reusable learnings strictly separated from seasonal and character-specific state:

1. **Universal PoE2 Skill** — [`.agents/skills/poe2-universal/SKILL.md`](.agents/skills/poe2-universal/SKILL.md)
   - Evergreen mechanics, trade search rules, live `poe.ninja` API querying, Trade League buy-vs-craft strategy, Vaal Orb Unique vs. Rare rules, Catalysts, Flasks/Charms, Weapon Set swapping, and PoB2 local verification.
2. **Seasonal Patch 1.0 Skill** — [`.agents/skills/poe2-season-1-0-conquerors/SKILL.md`](.agents/skills/poe2-season-1-0-conquerors/SKILL.md)
   - Patch 1.0 / 1.0.1 (*Conquerors of Wraeclast*) mechanics & economy: Verisium Runeforging, Runic Ward cutoffs, `Aldur's Legacy` arbitrage, Trial of Chaos (20–30 room pushes, Double Down wager overflow bug, Trialmaster Fates), Withered Willow anointing, Acts 1–6 `24/24` passives checklist, and league economy sleepers.
3. **Build Archetype Skill** — [`.agents/skills/poe2-titan-slam-warrior/SKILL.md`](.agents/skills/poe2-titan-slam-warrior/SKILL.md)
   - Reusable Slam Warrior (**Titan**) mechanics, verified Patch 1.0 skill/support scaling, `Runeforged Tidebreaker` + `Polcirkeln` loop, endgame socketables/jewels/charms, and dual-set Weapon Swap bossing.
4. **Character Data Log (NOT a Skill)** — [`characters/isolrem.md`](characters/isolrem.md)
   - Living character state for **`Isolrem`**: current level, attributes, resists, 9/9 equipped gear ledger + resale history, active links, Trial of Chaos run log, and next chase upgrades.

## Workspace Rules
- **Capture learnings in the right layer:** Route verified discoveries to Universal, Seasonal 1.0, Titan Warrior, or `characters/isolrem.md` instead of leaving them only in chat history.
- **Verify Patch 1.0 details:** Always check local `PathOfBuilding-PoE2` data files or live sources rather than relying on outdated Early Access (0.1–0.4) or PoE1 assumptions.
- **No PII in tracked files:** Never commit local usernames, OS user paths (`C:\Users\<name>`), personal emails, or logs. Character names (`Isolrem`) and in-game PoE references are fine.
- **Stay ToS-compliant:** Any scripts or helper tools must remain strictly within GGG's Terms of Service (read-only/offline helpers only; no automation, multi-action macros, or memory reading).
