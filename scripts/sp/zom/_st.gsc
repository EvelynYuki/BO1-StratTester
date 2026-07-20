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

	level thread on_player_connect();
	level thread init_client_dvars();
	level thread player_hud_init();
}

init_hooks()
{
	// remove magic_chest_movable init
	replace_func_safe( "maps/_zombiemode", "init_dvars", scripts\sp\zom\hooks\_st_zombiemode::init_dvars_hook, -1 );
	replace_func_safe( "maps/_zombiemode", "round_pause", scripts\sp\zom\hooks\_st_zombiemode::round_pause_hook, -1 );
	replace_func_safe( "maps/_zombiemode", "round_think", scripts\sp\zom\hooks\_st_zombiemode::round_think_hook, -1 );

	replace_func_safe( "maps/_zombiemode", "round_spawn_failsafe", scripts\sp\zom\hooks\_st_zombiemode::round_spawn_failsafe_hook, -1 ); // sph hud
	replace_func_safe( "maps/_zombiemode_spawner", "zombie_death_event", scripts\sp\zom\hooks\_st_zombiemode_spawner::zombie_death_event_hook, -1 ); // sph hud
}

init_dvars()
{
	level thread dvar_watcher();

	SetDvar( "sv_cheats", "1" );
	SetDvar( "st_version", ST_VERSION );

	// this is removed in the _zombiemode::init_dvars hook
	init_dvar( "magic_chest_movable", "1", ::chest_movable_callback );

	// hud
	init_dvar( "st_hud_command_print_offset", 0 );
    init_dvar( "st_game_timer", "1" );
    init_dvar( "st_round_timer", "1" );
    init_dvar( "st_hud_zombie_counter", "0" );
    init_dvar( "st_hud_sph", "0" );
    init_dvar( "st_hud_kills_per_shot_on", "0" );
    init_dvar( "st_hud_zone_health_bar", "none" );
    init_dvar( "st_hud_sprint_meter", "0" );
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