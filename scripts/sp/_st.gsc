#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_dvars;
#include scripts\sp\_st_hooks;
#include scripts\sp\_st_utility;

// include them so that the scripts actually get loaded
#include scripts\sp\zm\_st_zm;
#include scripts\sp\zt\_st_zt;
#include scripts\sp\sp\_st_sp;

#define ST_VERSION "2.5"

init()
{
	registerClientSys( "client_systems" ); // used for the hud across all modes

	// automatically enable cheats because its annoying to retype that every time
	SetDvar( "sv_cheats",  "1" );
	SetDvar( "st_version", ST_VERSION );

	// specific modes require specific setup
	init_gametype();

	level thread dvar_watcher();
	level thread on_player_connect();
	level thread init_client_dvars();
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
		players[i] init_client_dvar( "st_has_longersprint", 				"0" );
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
	}
}

init_gametype()
{
	gametype = undefined;

	if ( IsSubStr( GetDvar( "mapname" ), "zombie_" ) ) // zombies
	{
		gametype = "zm";	
	}
	else if ( level.script == "zombietron" ) // dead ops
	{
		gametype = "zt";
	}
	else if ( GetDvar( "blackopsmode" ) == "1" ) // campaign
	{
		gametype = "sp";
	}

	if ( !IsDefined( gametype ) )
	{
		return;
	}

	script_name = "scripts/sp/" + gametype + "/_st_" + gametype;
	func_name = gametype + "_init";
	init_func = getFunction( script_name, func_name );

	if ( IsDefined( init_func ) )
	{
		[[ init_func ]]();
	}
}