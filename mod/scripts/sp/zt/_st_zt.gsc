#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_dvars;
#include scripts\sp\_st_hooks;
#include scripts\sp\_st_utility;

zt_init()
{
	printf( ">>>>>>>>>>> ZT INIT" );

	zt_init_hooks();
	zt_init_dvars();

	scripts\sp\zt\_st_zt_hud::zt_init_hud();

	level thread zt_on_player_spawned();
	level thread zt_init_client_dvars();
}

zt_init_hooks()
{
	// give their lives and equipment
	replace_func_safe( "maps/_zombietron_main", "player_reset_score", scripts\sp\zt\hooks\_st_zombietron_main::player_reset_score_hook, -1 );

	// round value changes
	replace_func_safe( "maps/_zombietron_main", "begin_game", scripts\sp\zt\hooks\_st_zombietron_main::begin_game_hook, -1 );

	// spawn poles option
	replace_func_safe( "maps/_zombietron_pickups", "spawn_mines", scripts\sp\zt\hooks\_st_zombietron_pickups::spawn_mines_hook, -1 );

	// special rounds option
	replace_func_safe( "maps/_zombietron_main", "make_exit_magical", scripts\sp\zt\hooks\_st_zombietron_main::make_exit_magical_hook, -1 );
}

zt_init_dvars()
{
	init_dvar( "st_zt_round_number", 				"79" );
	init_dvar( "st_zt_spawn_poles", 				"1" );
	init_dvar( "st_zt_special_rounds", 				"0" );

	// equipment
	init_dvar( "st_zt_lives", 						"9" );
	init_dvar( "st_zt_nukes", 						"9" );
	init_dvar( "st_zt_boosts", 						"9" );

	init_dvar( "st_zt_fate_0", 						"furious_feet" );
	init_dvar( "st_zt_fate_1", 						"firepower" );
	init_dvar( "st_zt_fate_2", 						"friendship" );
	init_dvar( "st_zt_fate_3", 						"fortune" );
}

zt_on_player_spawned()
{
	for ( ;; )
	{
		level waittill( "st_spawned_player", player );
	}
}

zt_init_client_dvars()
{
	flag_wait( "all_players_connected" );

    players = get_players();
    for ( i = 0; i < players.size; i++ )
    {
        players[i] init_client_dvar( "st_hud_game_timer_value", 			"0:00" );
        players[i] init_client_dvar( "st_hud_round_timer_value", 			"0:00" );
    }
}