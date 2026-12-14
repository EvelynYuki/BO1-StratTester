## Refactor
- [x] Fix weapon preset issues (Gershes on Ascension, etc.)
- [x] Reimplement Astronaut toggle so that it is more aligned with vanilla.
- [x] Make any numeric option a numerical text input
- [ ] Spawn Zone Visualizer, shows the active spawn locations based where everyone is standing
- [ ] Dead Ops Arcade support
    - [x] Equipment
        - [x] Fate (per player)
        - [x] Lives
        - [x] Nukes
        - [x] Boosts
    - [x] Round Options
        - [x] Round Number
            - [ ] Fix not starting boss rounds or changing the arena
            - [ ] Fix appropriate bosses not spawning in with the zombies at higher rounds
        - [ ] Challenge Round (makes every round of the arena its appropriate challenge round)
        - [x] Spawn Poles
        - [x] Disable Armory/Bonus rounds
    - [ ] Make the options accessible in-game
- [ ] Campaign Support
    - [ ] Skipping to certain parts of the current mission
- [ ] Change perk options to a menu similar to `Create a Class` from Multiplayer, allowing each player to have their own set of perks.
- [ ] Change weapon presets menu to allow each player to select their own weapons, again similar to `Create a Class` from Multiplayer.

# BO1-StratTester
This is a mod for creating, testing, and learning new strategies in Call of Duty Black Ops. 

This mod is meant to be an all-encompassing mod, with loads of features and options to give yourself the loadout and map setup you need to practice your strategies.

## Installing
For those who prefer a video guide, [click here](https://www.youtube.com/watch?v=rTJs7evNRXo&ab_channel=TTS4life), just be sure to skip the game_mod part.

1. Create a `mods` folder in your Black Ops installation folder.
1. Head to the [Releases](https://github.com/5and5/BO1-StratTester/releases) page and download the latest version's zip file.
1. Drag the `Strat Tester` folder into your `mods` folder.
1. Launch Black Ops using Plutonium.
1. Select `MODS` on the TV, and click on `Strat Tester`. Launching through Steam does not give you the `MODS` option on the TV.
1. Enjoy! Everytime you want to strat tester you will need to start from step 4. Installing new versions will have you start at step 2. 

## Current Features
*Note* Some settings require a "Restart Level" to take effect.

### General
- 500,000 points on spawn
- Perks reserved on down, or not at all
- Spawn in with some, all, or no perks
- Remove out of playable area death barriers

### HUD
- Total Timer
- Round Timer
- Zombies remaining
- Seconds Per Horde (measured every second)
- Health Bar
- Current Zone
- Active Dog Spawns
- Sprint meter
    - Sprint meter colors can be customized using the following commands or through the config (if you use the console commands, they are automatically written to config)
        - `/cg_sprintMeterDisabledColor 0.8 0.1 0.1 0.2` - Color of the meter when you deplete your sprint and are recharging your sprint.
        - `/cg_sprintMeterEmptyColor 0.7 0.5 -.2 0.8` - Color the bar when you are nearly out of sprint  
        - `/cg_sprintMeterFullColor 0.8 0.8 0.8 0.8` - Color of the bar typically
        - `/hud_fade_sprint 1.7` - Time it takes for the sprint meter to fade.
    - Because the sprint meter is derived from the engine, and is the only way you can measure how much stamina you have within the confines of the game, some behavior may not work as desired (e.g. The bar will fade out when your sprint has grown more than what you would've had without Stamin-Up).

### Round Settings
- Set various starting rounds of your liking.
- Set a delay to navigate to where you need to start the round at game start
- Toggle the behavior of insta-kill rounds (either leave as is, or force enable / disable them for each round), useful for practicing round 163
- Set the number of zombies per horde (useful for getting accurate SPH's on maps like COTD or Moon where there are only 23 normal zombies per horde due to a persistent boss holding the 24th slot).
- Select the frequency of special rounds between every round, every 4 rounds every 5 rounds, or every 4/5 rounds (vanilla)
- Finish the round - This is not a toogleable option. Click on it to instantly finish the current round (will not work for special rounds like dogs or monkeys and will not kill special zombies like George or Astronaut)

### Box Settings
- Allow the box to roam from a particular location
- Force perfect trades
- Set a specific box location to practice hitting from

### Perks & Drops
- Choose what perks you spawn in with between all, none, or a typical high-round game perk setup
    - If setup set of perks is not to your liking, simply go with 'none' and go buy your own
- Toggle whether powerups spawn or not
- Toggle whether Carpenters, Fire Sales, or Death Machines spawn at an individual level

### Game Settings
- Enable/disbale Mule Kick on a map
- Turn on/off the power at start
- Open doors on start (this tries to keep some common high-round doors closed, so you can leave this on unless you're testing a certain strategy that requires a more unique door setup)
- Destroy all barriers on spawn
- Enable / Disable fixed backwards speed
- Enable / Disable infinite ammo
- Give weapons needed to perform a high-round game (typically the wonder-weapon, tactical grenade, and other weapons typically used in a high round game).

### Weapon Options
- Toggle if weapons are given on spawn
- Toggle if melee weapon (Bowie / Sickle) is given on spawn
- Toggle if mines (Claymore / Betty / Spikemore) is given on spawn
- Toggle if tacticals are given on spawn (Monkeys, Gershes etc.)
- Toggle if weapon overrides from the config are used
- Set weapon preset (check section [weapon presets](https://github.com/5and5/BO1-StratTester#weapon-presets))

### Map Options
- Set specific windows on Five
- Force activate a specific excavator
    - You can also type `/digger tunnel6|tunnel11|biodome` to activate a specific excavator.
- Disable Astro
- Disable George Romero
- Disable nova crawlers on Kino, Moon & Five
- Disable special zombies on Shang
- Show average kills per shot

### Weapon presets
Players (host only on coop games) can now select weapon preset. Weapon preset will set players current weapons. Changing preset mid-game will result in instant weapon change for all the players. Complete list of presets and what they do for each of the maps will be available soon!

Additionally to presets, host can set weapon overrides in his config to give players specific weapons upon spawn (this cannot be changed mid game!). For that to happen, entry in the config similar to this is required

```seta st_0_wpn1 "commando_upgraded_zm"```

Where `st_` is always there, that's strattester prefix.

Number `0` is a player ID. If you want to give this weapon to white player, set that to `0`, for blue player to `1`, for yellow player to `2`, for green player to `3`.

Fragment `wpn1` specifies which weapon it is, available options are `wpn1`, `wpn2` and `wpn3`, where `wpn3` will only be applied if perk settings award players mule kick.

Value of this entry must be a valid weapon code (full list of weapon codes will be available soon!), and weapon must be available on the map player wants to use weapon override on. If the code is not a valid weapon for a map, a weapon from the current preset will be used instead.

To specify tactical grenade (for maps like Ascension or Moon where there are more than one tactical grenades) use entry

```st_0_tact "1"```

Where value specifies the number of a grenade. `1` for Monkeys, `2` for Gersh, `3` for Dools and `4` for QED.

**Missing a crucial feature for you to get better at the game? We are open to requests!**

## Cheats

### List of Useful Cheats
- `/god` godmode
- `/demigod` godmode but you still get hit
- `/noclip` flying
- `/give ammo` refills ammo
- `/timescale 10` changes the speed of the game (10 is max)
- `/ai_disableSpawn 1` stops zombies from spawning
- `/fast_restart` restart map
- `/where` print "x y z" coordinates
- `/setviewpos x y z` teleport to "x y z" coordinates

### List of Useful Binds
Add to the strat tester config (`%LocalAppData%\Plutonium-oldstable\storage\t5\players\mods\Strat Tester\config.cfg`)

- `bind F1 "god"` binds godmode to F1
- `bind F2 "noclip"` binds noclip to F2
- `bind F3 "give ammo"` binds max ammo to F3
- `bind F4 "toggle timescale 5 1"` binds 5x timescale toggle to F4
- `bind F8 "give m16_gl_upgraded_zm"` binds give upgraded m16 to F8

### List of Weapon Commands (host only)
Remove the "upgraded" for none papped version

- `/give explosive_bolt_upgraded_zm` Upgraded crossbow
- `/give ray_gun_upgraded_zm` Upgraded raygun
- `/give m1911_upgraded_zm` Upgraded m1911
- `/give m16_gl_upgraded_zm` Upgraded m16
- `/give ithaca_upgraded_zm` Upgraded steakout
- `/give m14_upgraded_zm` Upgraded m14

## Compiling
1. You'll want to fork and then clone the project, if you are on Windows you need some form of git client, such as [GitHub Desktop](https://github.com/apps/desktop).
    - You can also clone with the `git clone https://github.com/<your-github-user>/BO1-StratTester.git` command. If you do it this way, you'll also need to clone the submodules with the `git submodule update --init` command.
1. Run `compile.py` and select your `Call of Duty Black Ops` path, then let it do it's thing. It will install [Zi0's fork of OpenAssetTools](https://github.com/Zi0MIX/OpenAssetTools) for menu pre-processing and fastfile building.
    - You will need Python 3.13 or later installed.
1. The compiled mod files can be found in the `mod/zone_out` folder.

## Contributing
Before reading this, it is recommended to read the [compiling section](#compiling) first.

You can edit the code to implement whatever features you desire using your favorite editor, then testing the changes by executing `/map_restart`. You will need to reload the mod using the `MODS` option on the TV for changes to appear in the menu. When you've made your changes, submit a pull request to the repo to be reviewed/tested.

Some important things to take into account when making changes:
- When calling functions from vanilla scripts, use `getFunction` as it will allow the mod to work across each different mode, the game will script compiler error otherwise. You can see examples of how this is done can be found throughout the existing scripts.
- This is built with Plutonium only in mind, have a look at [their documentation](https://plutonium.pw/docs/) when working on the mod, there are a lot of quality of life features built into the client.
- It is highly recommended to look at the vanilla game's GSC/CSC over at the [t5-scripts](https://github.com/plutoniummod/t5-scripts) repository, as you'll need to reference them when modifying the game.

## Credits

### Direct Contributors
- TTS4life 
- 5and5 
- lveez 
- Zi0
- EvelynYuki

### Others
- Porterico - Initial mod for Five Windows being set
- JBleezy - Reimagined/Code references
