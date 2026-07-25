#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_hud;
#include scripts\sp\zom\_st_box;
#include scripts\sp\zom\_st_perks;
#include scripts\sp\zom\_st_power;
#include scripts\sp\zom\_st_blockers;

#include scripts\sp\zom\_st_dvars;
#include scripts\sp\zom\_st_hooks;
#include scripts\sp\zom\_st_utility;

#define ST_VERSION "2.5"
#define DEBUG 1

/*
	Entry point for the mod, initial setup takes place here.
*/
init()
{
	registerClientSys( "client_systems" );

	init_hooks();
	init_dvars();
	init_hud();
	init_perk_setups();
	init_power_setups();
	init_excluded_blockers();

	scripts\sp\zom\_st_callbacks::register_callback( "between_round_over", ::override_next_special_round );

	level thread on_player_connect();
	level thread init_client_dvars();
	level thread watch_for_new_box_location();
}

init_hooks()
{
	// post zm setup, can't really hook main with replaceFunc, but this will suffice.
	replace_func_safe( "maps/_zombiemode", "round_start", scripts\sp\zom\hooks\_st_zombiemode::round_start_hook, -1 );
	// remove magic_chest_movable init
	replace_func_safe( "maps/_zombiemode", "init_dvars", scripts\sp\zom\hooks\_st_zombiemode::init_dvars_hook, -1 );
	// center the start delay timer
	replace_func_safe( "maps/_zombiemode", "round_pause", scripts\sp\zom\hooks\_st_zombiemode::round_pause_hook, -1 );
	// various round options
	replace_func_safe( "maps/_zombiemode", "round_think", scripts\sp\zom\hooks\_st_zombiemode::round_think_hook, -1 );
	// make window bleedouts count towards sph
	replace_func_safe( "maps/_zombiemode", "round_spawn_failsafe", scripts\sp\zom\hooks\_st_zombiemode::round_spawn_failsafe_hook, -1 );
	// insta kill rounds
	replace_func_safe( "maps/_zombiemode", "ai_calculate_health", scripts\sp\zom\hooks\_st_zombiemode::ai_calculate_health_hook, -1 );
	// kill out of bounds and weapons monitors
	replace_func_safe( "maps/_zombiemode", "player_too_many_weapons_monitor", scripts\sp\zom\_st_utility::nullstub, -1 );
	replace_func_safe( "maps/_zombiemode", "player_out_of_playable_area_monitor", scripts\sp\zom\_st_utility::nullstub, -1 );
	// dont take mule weapon on down
	replace_func_safe( "maps/_zombiemode", "take_additionalprimaryweapon", scripts\sp\zom\hooks\_st_zombiemode::take_additionalprimaryweapon_hook, -1 );

	// perfect trades
	replace_func_safe( "maps/_zombiemode_weapons", "treasure_chest_ChooseWeightedRandomWeapon", scripts\sp\zom\hooks\_st_zombiemode_weapons::treasure_chest_ChooseWeightedRandomWeapon_hook, -1 );

	// powerup stuff
	replace_func_safe( "maps/_zombiemode_powerups", "get_valid_powerup", scripts\sp\zom\hooks\_st_zombiemode_powerups::get_valid_powerup_hook, -1 );
	replace_func_safe( "maps/_zombiemode_powerups", "watch_for_drop", scripts\sp\zom\hooks\_st_zombiemode_powerups::watch_for_drop_hook, -1 );

	// sph hud
	replace_func_safe( "maps/_zombiemode_spawner", "zombie_death_event", scripts\sp\zom\hooks\_st_zombiemode_spawner::zombie_death_event_hook, -1 );

	// stop large amounts of dogs from spawning in on der riese
	replace_func_safe( "maps/zombie_cod5_factory_teleporter", "player_teleporting", scripts\sp\zom\hooks\_st_zombie_cod5_factory_teleporter::player_teleporting_hook, -1 );
}

init_dvars()
{
	level thread dvar_watcher();

	SetDvar( "sv_cheats", 						"1" );
	SetDvar( "st_version", 						ST_VERSION );

	// vanilla dvars
	init_dvar( "magic_chest_movable", 			"1", 			::chest_movable_callback );
    init_dvar( "scr_zm_extra_perk_all", 		"1" ); 			// fast_restart required

	// hud options
	init_dvar( "st_hud_command_print_offset", 	"0" );
    init_dvar( "st_game_timer", 				"1" );
    init_dvar( "st_round_timer", 				"1" );
    init_dvar( "st_hud_zombie_counter", 		"0" );
    init_dvar( "st_hud_sph", 					"0" );
    init_dvar( "st_hud_kills_per_shot_on", 		"0" );
    init_dvar( "st_hud_zone_health_bar", 		"none" );
    init_dvar( "st_hud_sprint_meter", 			"0" );

	// round options
	init_dvar( "st_round_number", 				"100" ); 		// fast_restart required
    init_dvar( "st_start_delay", 				"3" ); 			// fast_restart required
    init_dvar( "st_zombies_per_horde", 			"24", 			::horde_count_callback );
    init_dvar( "st_insta_round", 				"normal", 		::insta_round_callback );
    init_dvar( "st_next_special_round", 		"0", 			::next_special_callback );
    init_dvar( "st_finish_round", 				"0", 			::insta_round_callback );

	// perk options
	init_dvar( "st_perk_setup", 				"setup" );

	// powerup options
    init_dvar( "st_disable_powerups", 			"1", 			::disable_powerups_callback );
    init_dvar( "st_disable_carpenter", 			"1" );
    init_dvar( "st_disable_firesale", 			"1" );
    init_dvar( "st_disable_death_machine", 		"1" );

	// game options
    init_dvar( "st_starting_points", 			"500000" ); 	// fast_restart required
    init_dvar( "st_turn_power_on", 				"1" ); 			// fast_restart required
    //init_dvar( "st_open_doors", 				"1" ); 			// fast_restart required
}

init_client_dvars()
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
    }
}

on_player_connect()
{
	for ( ;; )
	{
		level waittill( "connecting", player );
		player thread on_player_spawned();
	}
}

on_player_spawned()
{
	self endon( "disconnect" );

	for ( ;; )
	{
		self waittill( "spawned_player" );
		
		self.score = GetDvarInt( "st_starting_points" );
		self thread init_player_hud();
		self thread give_perks();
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
	finish_round();
}

next_special_callback( new_value )
{
	override_next_special_round();
}

disable_powerups_callback( new_value )
{
	level.mutators[ "mutator_noPowerups" ] = new_value == "1";
}

post_zm_init()
{
	// max out the perk limit depending on whats in the map, customs can have a ton more
	vending_triggers = GetEntArray( "zombie_vending", "targetname" );
	level.max_perks = vending_triggers.size;

	// disable powerups
	disable_powerups_callback( GetDvar( "st_disable_powerups" ) );

	// game options
	level thread turn_on_power();
	level thread open_blockers();

	// some vanilla values have to be set here, such as level.zombie_ai_limit
	keys = GetArrayKeys( level._st_dvar_watchers );
	for ( i = 0; i < level._st_dvar_watchers.size; i++ )
	{
		[[ level._st_dvar_watchers[ keys[ i ] ].callback ]]( GetDvar( keys[ i ] ) );
	}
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
	start_delay = GetDvarInt( "st_start_delay" );
	if ( start_delay > 0 )
	{
		maps\_zombiemode::round_pause( start_delay );
	}

	// have to wait on five, as the doc rounds get reset
	if ( level.script == "zombie_pentagon" && GetDvar( "st_turn_power_on" ) == "1" )
	{
		flag_wait( "power_on" );
	}

	override_next_special_round();
}