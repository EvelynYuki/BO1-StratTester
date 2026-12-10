#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_dvars;
#include scripts\sp\_st_hooks;
#include scripts\sp\_st_utility;

zm_init()
{
	printf( ">>>>>>>>>>> ZM INIT" );

	zm_init_hooks();
	zm_init_dvars();

	scripts\sp\_st_callbacks::register_callback( "between_round_over", ::override_next_special_round );

	scripts\sp\zm\_st_zm_hud::init_hud();
	scripts\sp\zm\_st_zm_perks::init_perk_setups();
	scripts\sp\zm\_st_zm_power::init_power_setups();
	scripts\sp\zm\_st_zm_blockers::init_excluded_blockers();
	scripts\sp\zm\_st_zm_weapons::init_weapon_presets();

	level thread zm_on_player_spawned();
	level thread zm_init_client_dvars();
}

zm_init_hooks()
{
	// post zm setup, can't really hook main with replaceFunc, but this will suffice.
	replace_func_safe( "maps/_zombiemode", "round_start", scripts\sp\zm\hooks\_st_zombiemode::round_start_hook, -1 );
	
	// remove magic_chest_movable init
	replace_func_safe( "maps/_zombiemode", "init_dvars", scripts\sp\zm\hooks\_st_zombiemode::init_dvars_hook, -1 );
	
	// center the start delay timer
	replace_func_safe( "maps/_zombiemode", "round_pause", scripts\sp\zm\hooks\_st_zombiemode::round_pause_hook, -1 );
	
	// various round options
	replace_func_safe( "maps/_zombiemode", "round_think", scripts\sp\zm\hooks\_st_zombiemode::round_think_hook, -1 );
	replace_func_safe( "maps/zombie_moon", "moon_round_think_func", scripts\sp\zm\hooks\_st_zombie_moon::moon_round_think_func_hook, -1 );
	
	// insta kill rounds
	replace_func_safe( "maps/_zombiemode", "ai_calculate_health", scripts\sp\zm\hooks\_st_zombiemode::ai_calculate_health_hook, -1 );
	
	// kill out of bounds and weapons monitors
	replace_func_safe( "maps/_zombiemode", "player_too_many_weapons_monitor", scripts\sp\_st_utility::nullsub, -1 );
	replace_func_safe( "maps/_zombiemode", "player_out_of_playable_area_monitor", scripts\sp\_st_utility::nullsub, -1 );
	
	// dont take mule weapon on down
	replace_func_safe( "maps/_zombiemode", "take_additionalprimaryweapon", scripts\sp\zm\hooks\_st_zombiemode::take_additionalprimaryweapon_hook, -1 );
	
	// perfect trades
	replace_func_safe( "maps/_zombiemode_weapons", "treasure_chest_ChooseWeightedRandomWeapon", scripts\sp\zm\hooks\_st_zombiemode_weapons::treasure_chest_ChooseWeightedRandomWeapon_hook, -1 );
	
	// powerup stuff
	replace_func_safe( "maps/_zombiemode_powerups", "get_valid_powerup", scripts\sp\zm\hooks\_st_zombiemode_powerups::get_valid_powerup_hook, -1 );
	replace_func_safe( "maps/_zombiemode_powerups", "watch_for_drop", scripts\sp\zm\hooks\_st_zombiemode_powerups::watch_for_drop_hook, -1 );
	
	// sph and kills per shot
	replace_func_safe( "maps/_zombiemode_spawner", "zombie_death_event", scripts\sp\zm\hooks\_st_zombiemode_spawner::zombie_death_event_hook, -1 );
	
	// stop large amounts of dogs from spawning in on der riese
	replace_func_safe( "maps/zombie_cod5_factory_teleporter", "player_teleporting", scripts\sp\zm\hooks\_st_zombie_cod5_factory_teleporter::player_teleporting_hook, -1 );

	// setting five windows
	replace_func_safe( "maps/_zombiemode_zone_manager", "create_spawner_list", scripts\sp\zm\hooks\_st_zombiemode_zone_manager::create_spawner_list_hook, -1 );

	// disable director
	replace_func_safe( "maps/zombie_coast", "coast_spawn_init_delay", scripts\sp\zm\hooks\_st_zombie_coast::coast_spawn_init_delay_hook, -1 );
	replace_func_safe( "maps/_zombiemode_ai_director", "director_zombie_spawn", scripts\sp\zm\hooks\_st_zombiemode_ai_director::director_zombie_spawn_hook, -1 );

	// moon astro toggle
	replace_func_safe( "maps/_zombiemode_ai_astro", "astro_zombie_manager", scripts\sp\zm\hooks\_st_zombiemode_ai_astro::astro_zombie_manager_hook, -1 );

	// kill excavator vox on moon
	replace_func_safe( "maps/zombie_moon_digger", "play_digger_start_vox", scripts\sp\zm\hooks\_st_zombie_moon_digger::play_digger_start_vox_hook, -1 );
	replace_func_safe( "maps/zombie_moon_digger", "play_timer_vox", scripts\sp\zm\hooks\_st_zombie_moon_digger::play_timer_vox_hook, -1 );
}

zm_init_dvars()
{
	level.game_started = 0;
	SetDvar( "st_box_location", "" ); // reset here, that way its not trying to switch to a box from another map

	// vanilla dvars
	init_dvar( "magic_chest_movable", 						"1", 					::chest_movable_callback );
    init_dvar( "scr_zm_extra_perk_all", 					"1" ); 					// fast_restart required

	// hud options
	init_dvar( "st_hud_command_print_offset", 				"0" );
    init_dvar( "st_game_timer", 							"1" );
    init_dvar( "st_round_timer", 							"1" );
    init_dvar( "st_hud_zombie_counter", 					"0" );
    init_dvar( "st_hud_sph", 								"0" );
    init_dvar( "st_hud_kills_per_shot_on", 					"0" );
    init_dvar( "st_hud_zone_health_bar", 					"none" );
    init_dvar( "st_hud_sprint_meter", 						"0" );
	init_dvar( "st_hud_active_dog_spawns_on", 				"0" );

	// round options
	init_dvar( "st_round_number", 							"100" ); 				// fast_restart required
    init_dvar( "st_start_delay", 							"3" ); 					// fast_restart required
    init_dvar( "st_zombies_per_horde", 						"24", 					::horde_count_callback );
    init_dvar( "st_insta_round", 							"normal", 				::insta_round_callback );
    init_dvar( "st_next_special_round", 					"0", 					::next_special_callback );
    init_dvar( "st_finish_round", 							"0", 					::insta_round_callback );

	// perk options
	init_dvar( "st_perk_setup", 							"setup" );
	init_dvar( "st_retain_perks", 							"1" );

	// powerup options
    init_dvar( "st_disable_powerups", 						"1", 					::disable_powerups_callback );
    init_dvar( "st_disable_carpenter", 						"1" );
    init_dvar( "st_disable_firesale", 						"1" );
    init_dvar( "st_disable_death_machine", 					"1" );

	// game options
    init_dvar( "st_starting_points", 						"500000" ); 			// fast_restart required
    init_dvar( "st_turn_power_on", 							"1" ); 					// fast_restart required
    init_dvar( "st_open_doors", 							"1" ); 					// fast_restart required
	init_dvar( "st_open_windows", 							"1" );					// fast_restart required
	init_dvar( "st_fixed_backspeed", 						"1",					::backspeed_changed_callback );

	// weapon options
	init_dvar( "st_weapon_preset", 							"highround" );
	init_dvar( "st_use_cfg_weapons", 						"0" );
	init_dvar( "st_give_weapons", 							"1" );
	init_dvar( "st_give_melee", 							"1" );
	init_dvar( "st_give_mines", 							"1" );
	init_dvar( "st_give_tacticals", 						"1" );

	// map options
	init_dvar( "st_novas_active", 							"0" );

    init_dvar( "st_zombie_pentagon_disabled_window1", 		"conference_ne", 		::windows_changed_callback );
    init_dvar( "st_zombie_pentagon_disabled_window2", 		"hallway_e", 			::windows_changed_callback );

	init_dvar( "st_director_active", 						"0" );
	init_dvar( "st_shang_special_zombies", 					"0",					::shang_special_zombies_changed_callback );

	init_dvar( "st_astro_active", 							"0",					::astro_changed_callback );
	init_dvar( "st_digger_bio", 							"0" );
	init_dvar( "st_digger_t6", 								"0" );
	init_dvar( "st_digger_t11", 							"0" );

	init_dvar( "st_box_location", 							"", 					scripts\sp\zm\_st_zm_box::on_location_changed );
}

zm_init_client_dvars()
{
	flag_wait( "all_players_connected" );

    players = get_players();
    for ( i = 0; i < players.size; i++ )
    {
        players[i] init_client_dvar( "st_hud_game_timer_value", 			"0:00" );
        players[i] init_client_dvar( "st_hud_round_timer_value", 			"0:00" );
        players[i] init_client_dvar( "st_hud_zombie_counter_value", 		"0" );
        players[i] init_client_dvar( "st_hud_sph_value", 					"0" );
        players[i] init_client_dvar( "st_hud_kills_per_shot", 				"0" );
        players[i] init_client_dvar( "st_hud_zone_name", 					"" );
        players[i] init_client_dvar( "st_hud_health_bar_value", 			"100" );
        players[i] init_client_dvar( "st_hud_health_bar_width", 			"100" );
		players[i] init_client_dvar( "st_has_longersprint", 				"0" );
    }
}

zm_on_player_spawned()
{
	for ( ;; )
	{
		level waittill( "st_spawned_player", player );

		player.score = GetDvarInt( "st_starting_points" );
		
		player thread scripts\sp\zm\_st_zm_hud::init_player_hud();
		player thread scripts\sp\zm\_st_zm_perks::give_perks();
		player thread scripts\sp\zm\_st_zm_weapons::give_weapon_preset();
		
		player thread backspeed_changed_callback( GetDvar( "st_fixed_backspeed" ) );
	}
}

pre_round_start()
{
	// max out the perk limit depending on whats in the map, customs can have a ton more
	vending_triggers = GetEntArray( "zombie_vending", "targetname" );
	level.max_perks = vending_triggers.size;

	// disable powerups
	disable_powerups_callback( GetDvar( "st_disable_powerups" ) );

	// make the excavators haul ass
	level.diggers_global_time = 5;

	// game options
	level thread scripts\sp\zm\_st_zm_power::turn_on_power();
	level thread scripts\sp\zm\_st_zm_blockers::open_blockers();

	if ( level.script == "zombie_moon" )
	{
		level thread scripts\sp\zm\_st_zm_excavators::excavator_watcher();
	}

	// some vanilla values have to be set here, such as level.zombie_ai_limit
	keys = GetArrayKeys( level._st_dvar_watchers );
	for ( i = 0; i < level._st_dvar_watchers.size; i++ )
	{
		[[ level._st_dvar_watchers[ keys[i] ].callback ]]( GetDvar( keys[i] ) );
	}
}

pre_round_think()
{
	// set the round
	level.round_number = GetDvarInt( "st_round_number" );
	if ( level.round_number != 1 )
	{
		level.first_round = false;
	}

	// set the spawn delay and move speed, correctly calculates for the set round
	level.zombie_move_speed = 1;
	level.zombie_vars[ "zombie_spawn_delay" ] = 2;
	timer = level.zombie_vars[ "zombie_spawn_delay" ];
	
	for ( i = 1; i < level.round_number; i++ )
	{
		if ( level.zombie_vars[ "zombie_spawn_delay" ] > .08 )
		{
			level.zombie_vars[ "zombie_spawn_delay" ] = level.zombie_vars[ "zombie_spawn_delay" ] * .95;
		}			
		else if ( level.zombie_vars[ "zombie_spawn_delay" ] < .08 )
		{
			level.zombie_vars[ "zombie_spawn_delay" ] = .08;
		}

		level.zombie_move_speed = i * level.zombie_vars[ "zombie_move_speed_multiplier" ];
	}

	// starting delay, but only if its not 0 (refactor change)
	// do not do this here on moon, as it requires the player to teleport
	if ( level.script != "zombie_moon" )
	{
		start_delay = GetDvarInt( "st_start_delay" );
		if ( start_delay > 0 )
		{
			[[ getFunction( "maps/_zombiemode", "round_pause" ) ]]( start_delay );
		}
	}

	// have to wait on five, as the doc rounds get reset
	if ( level.script == "zombie_pentagon" && GetDvar( "st_turn_power_on" ) == "1" )
	{
		flag_wait( "power_on" );
	}

	override_next_special_round();
}

override_next_special_round()
{
	level.dog_health = 1600;
	level.dog_round_count = 5;
	level.monkeys_encountered = 4;

	switch ( GetDvarInt( "st_next_special_round" ) )
	{
		case 1: // 1 => 4/5 rounders like normal
			level.next_dog_round = level.round_number + RandomIntRange( 3, 5 );
			level.next_thief_round = level.round_number + RandomIntRange( 3, 5 );
			level.next_monkey_round = level.round_number + RandomIntRange( 3, 5 );
			level.prev_thief_round = level.next_thief_round;
			break;

		case 2: // 2 => 4 rounders
			level.next_dog_round = level.round_number + 3;
			level.next_thief_round = level.round_number + 3;
			level.next_monkey_round = level.round_number + 3;
			level.prev_thief_round = level.next_thief_round;
			break;

		case 3: // 3 => 5 rounders
			level.next_dog_round = level.round_number + 4;
			level.next_thief_round = level.round_number + 4;
			level.next_monkey_round = level.round_number + 4;
			level.prev_thief_round = level.next_thief_round;
			break;

		case 4: // 4 => every round
			level.next_dog_round = level.round_number;
			level.next_thief_round = level.round_number;
			level.next_monkey_round = level.round_number;
			level.prev_thief_round = level.next_thief_round;
			break;

		default:
			level.next_dog_round = level.round_number + 1;
			level.next_thief_round = level.round_number + 1;
			level.next_monkey_round = level.round_number + 1;
			level.prev_thief_round = level.next_thief_round;
			break;
	}
}

chest_movable_callback( new_value )
{
	if ( new_value != "0" && level.script == "zombie_cod5_prototype" )
	{
		SetDvar( "magic_chest_movable", "0" );
	}
}

horde_count_callback( new_value )
{
	limit = Int( new_value );

	// the engine limits this to 32, but idk if script does
	if ( limit > 32 )
	{
		limit = 32;
	}

	level.zombie_ai_limit = limit;
	SetAILimit( level.zombie_ai_limit );
}

insta_round_callback( new_value )
{
	scripts\sp\zm\_st_zm_utility::finish_round();
}

next_special_callback( new_value )
{
	override_next_special_round();
}

disable_powerups_callback( new_value )
{
	level.mutators[ "mutator_noPowerups" ] = new_value == "1";
}

backspeed_changed_callback( value )
{
    level endon( "end_game" );
    self endon( "disconnect" );

	if ( !IsPlayer( self ) )
	{
		return;
	}

	if ( value == "1" )
	{
    	self SetClientDvars( "player_backSpeedScale", "1", "player_strafeSpeedScale", "1" );
	}
	else
	{
    	self SetClientDvars( "player_backSpeedScale", "0.7", "player_strafeSpeedScale", "0.8" );
	}
}

windows_changed_callback( value )
{
	[[ getFunction( "maps/_zombiemode_zone_manager", "reinit_zone_spawners" ) ]]();
}

shang_special_zombies_changed_callback( value )
{
	if ( level.script != "zombie_temple" )
	{
		return;
	}

	if ( value == "1" )
	{
		level.napalm_zombie_spawners = GetEntArray( "napalm_zombie_spawner", "script_noteworthy" );
		level.sonic_zombie_spawners = GetEntArray( "sonic_zombie_spawner", "script_noteworthy" );
	}
	else
	{
		level.napalm_zombie_spawners = [];
		level.sonic_zombie_spawners = [];	
	}
}

astro_changed_callback( value )
{
	if ( value == "0" )
	{
		astro = GetEnt( "astronaut_zombie_ai", "targetname" );
		if ( IsDefined( astro ) )
		{
			astro DoDamage( astro.health + 1, astro.origin );
		}
	}
}