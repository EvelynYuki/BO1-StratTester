#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_hooks;

get_valid_powerup_hook()
{
	if ( isdefined( level.zombie_powerup_boss ) )
	{
		i = level.zombie_powerup_boss;
		level.zombie_powerup_boss = undefined;
		return level.zombie_powerup_array[ i ];
	}

	if ( isdefined( level.zombie_powerup_ape ) )
	{
		powerup = level.zombie_powerup_ape;
		level.zombie_powerup_ape = undefined;
		return powerup;
	}

	powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
	while( 1 )
	{
		// Carpenter needs 5 destroyed windows
		if( powerup == "carpenter" && ( [[ getFunction( "maps/_zombiemode_powerups", "get_num_window_destroyed" ) ]]() < 5 || GetDvar( "st_disable_carpenter" ) == "1" ) )
		{	
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		
		// Don't bring up fire_sale if the box hasn't moved or it it's already on
		else if( powerup == "fire_sale" && 
				 ( level.zombie_vars["zombie_powerup_fire_sale_on"] == true || 
				   level.chest_moves < 1 ||
				   GetDvar( "st_disable_firesale" ) == "1" ) )
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "all_revive" )
		{
			if ( !maps\_laststand::player_num_in_laststand() ) //PI ESM - at least one player have to be down for this power-up to appear
			{
				powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
			}
		}
		else if ( powerup == "bonfire_sale" )	// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "minigun" && ( [[ getFunction( "maps/_zombiemode_powerups", "minigun_no_drop" ) ]]() || GetDvar( "st_disable_death_machine" ) == "1" ) ) // don't drop unless life bought in solo, or power has been turned on
		{			
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if ( powerup == "free_perk" )		// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "tesla" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "random_weapon" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "bonus_points_player" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "bonus_points_team" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "lose_points_team" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "lose_perk" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else if( powerup == "empty_clip" )					// never drops with regular powerups
		{
			powerup = [[ getFunction( "maps/_zombiemode_powerups", "get_next_powerup" ) ]]();
		}
		else
		{
			return( powerup );
		}
	}
}

watch_for_drop_hook()
{
	flag_wait( "begin_spawning" );
	level.last_score_drop = 0;

	// lveez - use this instead of the zombie_vars variable as it gets reset to 2000 at some point
	point_drop_increment = GetDvarInt( "st_point_drop_increment" );
	original_drop_inc = point_drop_increment;

	players = get_players();
	score_to_drop = ( players.size * level.zombie_vars[ "zombie_score_start_" + players.size + "p" ] ) + point_drop_increment;

	while ( 1 )
	{
		flag_wait( "zombie_drop_powerups" );

		players = get_players();

		curr_total_score = 0;

		for ( i = 0; i < players.size; i++ )
		{
			curr_total_score += players[i].score_total;
		}

		// lveez - update it if it is changed mid game, uses previous point drop to update next point drop score.
		if ( GetDvarInt("st_point_drop_increment") != original_drop_inc )
		{
			point_drop_increment = GetDvarInt( "st_point_drop_increment" );
			original_drop_inc = point_drop_increment;
			score_to_drop = level.last_score_drop + point_drop_increment;
		}

		if ( point_drop_increment == 0 || GetDvar( "st_disable_powerups" ) == "1" )
		{
			wait 0.5;
			continue;
		}

		if ( curr_total_score > score_to_drop )
		{
			point_drop_increment *= 1.14;
			level.last_score_drop = score_to_drop;
			score_to_drop = curr_total_score + point_drop_increment;
			level.zombie_vars[ "zombie_drop_item" ] = 1;
		}

		wait 0.5;
	}
}