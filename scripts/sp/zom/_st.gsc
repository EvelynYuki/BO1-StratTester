#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_hud;
#include scripts\sp\zom\_st_hooks;
#include scripts\sp\zom\_st_dvars;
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

	scripts\sp\zom\_st_callbacks::register_callback( "between_round_over", ::override_next_special_round );

	level thread on_player_connect();
	level thread init_client_dvars();
	level thread player_hud_init();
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

	// perfect trades
	replace_func_safe( "maps/_zombiemode_weapons", "treasure_chest_ChooseWeightedRandomWeapon", scripts\sp\zom\hooks\_st_zombiemode_weapons::treasure_chest_ChooseWeightedRandomWeapon_hook, -1 );

	// sph hud
	replace_func_safe( "maps/_zombiemode_spawner", "zombie_death_event", scripts\sp\zom\hooks\_st_zombiemode_spawner::zombie_death_event_hook, -1 );
}

init_dvars()
{
	level thread dvar_watcher();

	SetDvar( "sv_cheats", "1" );
	SetDvar( "st_version", ST_VERSION );
	SetDvar( "scr_force_weapon", get_wonder_weapon() );

	init_dvar( "magic_chest_movable", 			"1", 			::chest_movable_callback );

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
	init_dvar( "st_round_number", 				"100" );
    init_dvar( "st_start_delay", 				"3" );
    init_dvar( "st_zombies_per_horde", 			"24", 			::horde_count_callback );
    init_dvar( "st_insta_round", 				"normal", 		::insta_round_callback );
    init_dvar( "st_next_special_round", 		"0", 			::next_special_callback );
    init_dvar( "st_finish_round", 				"0", 			::insta_round_callback );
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
		level notify( "st_spawned_player", self );
		self.score = 500000;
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

post_zm_init()
{
	// some vanilla values have to be set here, such as level.zombie_ai_limit
	keys = GetArrayKeys( level._st_dvar_watchers );
	for ( i = 0; i < level._st_dvar_watchers.size; i++ )
	{
		[[ level._st_dvar_watchers[ keys[ i ] ].callback ]]( GetDvar( keys[ i ] ) );
	}
}

override_next_special_round()
{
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

watch_for_new_box_location()
{
	level waittill( "fade_introblack" );

	for ( ;; )
	{
		if ( GetDvar( "st_" + level.script + "_boxlocation" ) != "" )
		{			
			level.chests[ level.chest_index ] hide_current_chest();
			level.chest_accessed = 0;

			choose_next_chest_location();

			level.chests[ level.chest_index ] maps\_zombiemode_weapons::show_chest();
			level.chests[ level.chest_index ] maps\_zombiemode_weapons::hide_rubble();
		}

		wait 1;
	}
}

choose_next_chest_location()
{
	for ( i = 0; i < level.chests.size; i++ )
	{
		if ( level.chests[i].script_noteworthy == GetDvar( "st_" + level.script + "_boxlocation" ) )
		{
			level.chest_index = i;
			break;
		}
	}

	SetDvar( "st_" + level.script + "_boxlocation", "" );
}

hide_current_chest()
{
	// wait for box to close before moving it -> could cause bugs if you hide it when open
	while ( ( IsDefined( self._box_open ) && is_true( self._box_open ) ) || flag( "moving_chest_now" ) )
	{
		wait 0.05;
	}

	self SetVisibleToAll();
	self maps\_zombiemode_weapons::hide_chest();
	self maps\_zombiemode_weapons::show_rubble();
}