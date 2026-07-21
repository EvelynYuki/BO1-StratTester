# Refactor
- [x] Move UI somewhere else, current menu overrides Plutonium's changes which are important.
- [x] Scrap all existing scripts, decision made after looking at everything, definitely difficult to maintain.
- [x] Introduce compile script:
    - [x] Add `gsc-tool` for the preprocessor (use iw5 as the mode).
    - [x] Link the mod and create `mod.iwd` with all scripts and locstrings.
    - [x] Copy the compiled mod to the Plutonium `mods` folder.
- [ ] Start from zero and remake the mod using Plutonium's modding features.
    - [x] HUD Options
    - [x] Round Options
    - [ ] Box Options
        - [x] Box Can Move
        - [ ] Perfect Trades
        - [ ] Current Location
    - [ ] Perks & Drops
        - [ ] Set Perks
            - [ ] Retain perks on down
        - [ ] Powerups
        - [ ] Carpenters
        - [ ] Fire Sales
        - [ ] Death Machines
    - [ ] Game Options
        - [x] Starting Points
        - [x] Mule Kick
        - [ ] Power
        - [ ] Open Doors (abuse zombie_unlock_all for this one)
        - [ ] Open Windows
        - [ ] Fixed Backspeed
        - [ ] Infinite Ammo (use player_sustainAmmo instead)
    - [ ] Weapon Options
        - [ ] Give Weapons
        - [ ] Give Melee Weapon
        - [ ] Give Claymores
        - [ ] Give Tacticals
        - [ ] Use Config Weapons
        - [ ] Weapon Preset
    - [ ] Map Specific Options
        - [x] Active Dog Spawns (Der Riese)
        - [ ] Kills Per Shot (Moon, Der Riese, Nacht, Shi No Numa, Ascension, Kino Der Toten)
        - [ ] Disable George (Call of The Dead)
        - [ ] Excavators (Moon)
        - [ ] Disable Astronaut (Moon)
        - [ ] Disable Novas (Kino Der Toten, "FIVE", Moon)
        - [ ] Disable Special Zombies (Shangri-La)
        - [ ] Inactive Windows ("FIVE")
- [ ] Split localized strings into multiple files for better readability.

Stuff that can happen in later prs:
- [ ] Add Dead Ops Arcade support.
    - [ ] Round Options
        - [ ] Round Number
        - [ ] Persistent Boss Rounds
        - [ ] Challenge Round
    - [ ] Arena Options
        - [ ] Arena
        - [ ] Arena Stage
        - [ ] Spawn Poles
    - [ ] Equipment
        - [ ] Fate
        - [ ] Lives
        - [ ] Nukes
        - [ ] Boosts
- [ ] Add Campaign support by allowing to skip to certain points of a mission.
- [ ] Remove weapon presets system, create menu that allows players to select which weapons they want given.
- [ ] Remove perks option and replace with a menu that allows players to select which perks they want given.
- [ ] Remove "Open Doors" option and replace with a menu that allows players to select which doors they want opened.

## Compiling
1. Place [`gsc-tool.exe`](https://github.com/xensik/gsc-tool) in the root of the project, right next to the `mod.csv` file.
2. Run `compile.py` as admin (or run VS Code as admin and run it from there), it needs elevated permissions due to how game_mod's launcher works.
3. Files will automatically get moved to `%LocalAppData%\Plutonium\storage\t5\mods\Strat Tester` for convenience.