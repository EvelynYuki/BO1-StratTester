#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_hooks;
#include scripts\sp\zom\_st_utility;
#include scripts\sp\zom\_st_hud;

// TODO: use gsc-tool to preprocess this:
// #define ST_VERSION 2.5

/*
	Entry point for the mod, initial setup takes place here.
*/
init()
{
	init_dvars();
	hook_functions();

	level thread init_client_dvars();
	level thread on_player_connect();

	registerClientSys( "client_systems" );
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
		self thread init_player_hud();
	}
}

hook_functions()
{
	// _zombiemode.gsc
}

init_dvars()
{
	SetDvar( "sv_cheats", "1" );
	SetDvar( "st_version", "2.5" );

	// this is removed in the _zombiemode::init_dvars hook
	init_dvar( "magic_chest_movable", "1", true );

	// hud
	init_dvar( "st_hud_command_print_offset", 0 );
    init_dvar( "st_hud_total_timer_on", "1" );
    init_dvar( "st_hud_round_timer_on", "1" );
    init_dvar( "st_hud_enemy_counter_on", "0" );
    init_dvar( "st_hud_sph_on", "0" );
    init_dvar( "st_hud_kills_per_shot_on", "0" );
    init_dvar( "st_hud_zone_health_bar", "none" );
    init_dvar( "st_hud_drawsprint", "0" );
}

init_client_dvars()
{
	flag_wait( "all_players_connected" );

    players = get_players();
    for ( i = 0; i < players.size; i++ )
    {
        players[i] init_client_dvar( "st_hud_enemy_counter_value", 		"0" );
        players[i] init_client_dvar( "st_hud_sph", 						"0" );
        players[i] init_client_dvar( "st_hud_kills_per_shot", 			"0" );
        players[i] init_client_dvar( "st_hud_zone_name", 				"" );
        players[i] init_client_dvar( "st_hud_health_bar_value", 		"100" );
        players[i] init_client_dvar( "st_hud_health_bar_width", 		"100" );
    }
}