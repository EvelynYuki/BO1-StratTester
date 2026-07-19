# Refactor
When compiling, make sure that `localizedstrings` and `scripts` are both included in the iwd.

- [x] Move UI somewhere else, current menu overrides Plutonium's changes which are important.
- [x] Scrap all existing scripts, decision made after looking at everything, definitely difficult to maintain.
- [ ] Introduce compile script:
    - [ ] Add `gsc-tool` for the preprocessor (use iw5 as the mode).
    - [ ] Link the mod and create `mod.iwd` with all scripts and locstrings.
    - [ ] Copy the compiled mod to the Plutonium `mods` folder.
- [ ] Start from zero and remake the mod using Plutonium's modding features.
- [ ] Split localized strings into multiple files for better readability.
- [ ] Implement Dead Ops Arcade support.
- [ ] Add Campaign support by allowing to skip to certain points of a mission.

Stuff that can happen in later prs:
- [ ] Remove weapon presets system, create menu that allows players to select which weapons they want given.
- [ ] Remove perks option and replace with a menu that allows players to select which perks they want given.
- [ ] Remove "Open Doors" option and replace with a menu that allows players to select which doors they want opened.