# T5-StratTester
A fork of 5and5's strat tester mod that is a complete rewrite of the entire mod so that it is easier to work with while also restoring potential non-vanilla changes. This only works on Plutonium as they offer modding features that allow for a more controlled environment, and much cleaner scripts.

## Planned Features
These are the following things that were changed from 2.4:
- [x] Fix weapon preset issues (Gershes on Ascension, etc.)
- [x] Reimplement Astronaut toggle so that it is more aligned with vanilla.
- [x] Make any numeric option a numerical text input
- [ ] Dead Ops Arcade support
    - [x] Equipment
        - [x] Fate
        - [x] Lives
        - [x] Nukes
        - [x] Boosts
    - [x] Round Options
        - [x] Round Number
        - [ ] Challenge Round (makes every round of the arena its appropriate challenge round)
        - [ ] Spawn Poles
- [ ] Campaign Support
    - [ ] Skipping to certain parts of the current mission
- [ ] Change perk options to a menu similar to `Create a Class` from Multiplayer, allowing each player to have their own set of perks.
- [ ] Change weapon presets menu to allow each player to select their own weapons, again similar to `Create a Class` from Multiplayer.

## Building
1. Install Mod Tools ([video guide](https://www.youtube.com/watch?v=PoeU7zFN2WM))
1. You'll want to fork and then clone the project, if you are on Windows you need some form of git client, such as GitHub Desktop.
    - You can also clone with `git clone https://github.com/<your-github-user>/T5-StratTester.git`
    - You'll want to clone the project into your `mods` folder of your mod tools install for the compile script to work.
1. Edit the mod to implement whatever features you desire using your favorite editor.
1. Place [`gsc-tool.exe`](https://github.com/xensik/gsc-tool/releases/latest) in the root of the project, right next to the `mod.csv` file.
1. Run `compile.py` as admin (or run VS Code as admin and run it from there), it needs elevated permissions due to how game_mod's launcher works.
1. Compiled mod will automatically get moved to `%LocalAppData%\Plutonium-oldstable\storage\t5\mods\Strat Tester` for convenience.

Something to note, when calling functions from vanilla scripts, use `getFunction` as it will allow the mod to work across each different mode.
