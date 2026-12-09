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

## Compiling
You will need [Plutonium Oldstable](https://b2.wtf/tools/competitive-launcher) and [the game from Steam](https://store.steampowered.com/app/42700/Call_of_Duty_Black_Ops/) installed.

1. You'll want to fork and then clone the project, if you are on Windows you need some form of git client, such as GitHub Desktop. You can also clone with the `git clone https://github.com/<your-github-user>/T5-StratTester.git` command.
1. Run `compile.py` and give it your `Call of Duty Black Ops` path, then let it do it's thing. It will install [Zi0's fork of OpenAssetTools](https://github.com/Zi0MIX/OpenAssetTools) for menu pre-processing, as well as [gsc-tool](https://github.com/xensik/gsc-tool) for parsing purposes.
1. The compiled mod will automatically get moved to `%LocalAppData%\Plutonium-oldstable\storage\t5\mods\Strat Tester` for convenience.

## Contributing
Pull Requests are always welcome, however:
- When calling functions from vanilla scripts, use `getFunction` as it will allow the mod to work across each different mode. You can see examples of how this is done can be found throughout the existing source code.
- This is built with Plutonium only in mind, have a look at [their documentation](https://plutonium.pw/docs/) when working on the mod.