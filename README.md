# Path of Exile 2 — Agent Skills & Theorycrafting Workspace

A structured **Path of Exile 2 (Patch 1.0 – Conquerors of Wraeclast)** agent skills repository, build knowledge base, and character progression log.

## Repository Structure

Knowledge is cleanly separated into **four layers** so reusable skills stay clean while seasonal and character-specific data can evolve independently:

| Layer | Path | Scope |
| :--- | :--- | :--- |
| **Universal Skill** | [`.agents/skills/poe2-universal/SKILL.md`](.agents/skills/poe2-universal/SKILL.md) | Evergreen PoE2 mechanics, trade search rules, live `poe.ninja` API usage, buy-vs-craft strategy, Vaal Orb rules (Unique vs. Rare), Catalysts, Flasks/Charms, Weapon Set swapping, and PoB2 local data verification. |
| **Seasonal 1.0 Skill** | [`.agents/skills/poe2-season-1-0-conquerors/SKILL.md`](.agents/skills/poe2-season-1-0-conquerors/SKILL.md) | Patch 1.0 / 1.0.1 (*Conquerors of Wraeclast*) mechanics & economy: Verisium Runeforging, Runic Ward cutoffs, `Aldur's Legacy` arbitrage, Trial of Chaos (20–30 room pushes, Double Down overflow warning, Trialmaster Fates), Withered Willow anointing, Acts 1–6 `24/24` passives checklist, and league economy sleepers. |
| **Build Archetype Skill** | [`.agents/skills/poe2-titan-slam-warrior/SKILL.md`](.agents/skills/poe2-titan-slam-warrior/SKILL.md) | Reusable Slam Warrior (**Titan**) playbook: verified Patch 1.0 skill/support scaling (`Sunder`, `Anchor Drop`, `Hammer of the Gods`, `Seismic Cry`, `Heralds`, `Time of Need`), `Runeforged Tidebreaker` + `Polcirkeln` loop, endgame socketables/jewels/charms, and dual-set Weapon Swap bossing. |
| **Character Data Log** | [`characters/isolrem.md`](characters/isolrem.md) | Character-specific state for **`Isolrem`** (not a skill): level, stats, 9/9 equipped gear ledger & resale history, current links, Trial of Chaos run highlights, and upgrade roadmap. |
| **Workspace Rules** | [`AGENTS.md`](AGENTS.md) | Agent instructions, local setup pointers, and ToS guidelines. |
| **Filter Updater** | [`scripts/update-neversink-filters.ps1`](scripts/update-neversink-filters.ps1) | Portable PowerShell updater (plus `scripts/update-filters.bat`) that syncs NeverSink PoE2 filters into your PoE2 Documents folder. |

## Third-Party Tooling (Excluded from Git)

The following external tools are `.gitignore`d and installed locally alongside this repo:

- **[Path of Building Community (PoE2)](https://github.com/PathOfBuildingCommunity/PathOfBuilding-PoE2)** — Portable build planner; its `Data/` and `Modules/` Lua/JSON files serve as the local Patch 1.0 source of truth for verifying skill tags, modifier tiers, and formulas (`PathOfBuilding-PoE2/`).
- **[Exiled Exchange 2](https://github.com/Kvan7/Exiled-Exchange-2)** — In-game price-checking overlay (`Exiled-Exchange-2/`, requires Windowed Fullscreen, default hotkey `Ctrl + D`).
- **[NeverSink's Filter for PoE2](https://github.com/NeverSinkDev/NeverSink-Filter-for-PoE2)** — Community loot filters (`NeverSink-Filter-for-PoE2/`), kept up to date via `scripts/update-filters.bat`.
- **[poe.ninja (PoE2)](https://poe.ninja/poe2)** — Live Currency Exchange economy API for real-time rates and liquidity checks.

## Terms of Service

All documentation, scripts, and referenced tools in this repository are strictly read-only/offline helpers compliant with Grinding Gear Games' Terms of Service (no automation, multi-action macros, or memory reading).
