#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_hooks;

init_dvars_hook()
{
	setSavedDvar( "fire_world_damage", "0" );	
	setSavedDvar( "fire_world_damage_rate", "0" );	
	setSavedDvar( "fire_world_damage_duration", "0" );	

	if( GetDvar( "zombie_debug" ) == "" )
	{
		SetDvar( "zombie_debug", "0" );
	}

	if( GetDvar( "zombie_cheat" ) == "" )
	{
		SetDvar( "zombie_cheat", "0" );
	}

	if(GetDvar( "magic_box_explore_only") == "")
	{
		SetDvar( "magic_box_explore_only", "1" );
	}

	SetDvar( "revive_trigger_radius", "75" ); 
	SetDvar( "player_lastStandBleedoutTime", "45" );

	SetDvar( "scr_deleteexplosivesonspawn", "0" );

	// HACK: To avoid IK crash in zombiemode: MikeA 9/18/2009	
	//setDvar( "ik_enable", "0" );
}

round_start_hook()
{
	scripts\sp\zom\_st::post_zm_init();
	invoke_replaced_func( "maps/_zombiemode", "round_start" );
}

round_think_hook()
{
	// set the round
	level.round_number = GetDvarInt( "st_round_number" );
	if ( level.round_number != 1 )
	{
		level.first_round = false;
	}

	scripts\sp\zom\_st::override_next_special_round();

	// set the spawn delay and move speed, correctly calculates for the set round
	level.zombie_vars[ "zombie_spawn_delay" ] = 2;
	level.zombie_move_speed = 1;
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

	// VANILLA
	for ( ;; )
	{
		// Strat Tester: run the callbacks before the notify, as the special rounds need to be set
		scripts\sp\zom\_st_callbacks::invoke_callbacks( "between_round_over" );
		level notify( "between_round_over" );

		maxreward = 50 * level.round_number;
		if ( maxreward > 500 )
		{
			maxreward = 500;
		}
		level.zombie_vars[ "rebuild_barrier_cap_per_round" ] = maxreward;

		level.pro_tips_start_time = GetTime();
		level.zombie_last_run_time = GetTime();
	
        level thread maps\_zombiemode_audio::change_zombie_music( "round_start" );
		maps\_zombiemode::chalk_one_up();
		maps\_zombiemode_powerups::powerup_round_start();

		players = get_players();
		array_thread( players, maps\_zombiemode_blockers::rebuild_barrier_reward_reset );

		level thread maps\_zombiemode::award_grenades_for_survivors();

		bbPrint( "zombie_rounds: round %d player_count %d", level.round_number, players.size );

		level.round_start_time = GetTime();
		level thread [[ level.round_spawn_func ]]();

		level notify( "start_of_round" );
		scripts\sp\zom\_st_callbacks::invoke_callbacks( "start_of_round" );

		[[ level.round_wait_func ]]();

		level.first_round = false;
		level notify( "end_of_round" );
		scripts\sp\zom\_st_callbacks::invoke_callbacks( "end_of_round" );
		
		level thread maps\_zombiemode_audio::change_zombie_music( "round_end" );
		
		UploadStats();

		if ( 1 != players.size )
		{
			level thread maps\_zombiemode::spectators_respawn();
		}

		level maps\_zombiemode::chalk_round_over();

		// here's the difficulty increase over time area
		timer = level.zombie_vars["zombie_spawn_delay"];
		if ( timer > 0.08 )
		{
			level.zombie_vars["zombie_spawn_delay"] = timer * 0.95;
		}
		else if ( timer < 0.08 )
		{
			level.zombie_vars["zombie_spawn_delay"] = 0.08;
		}

		// Increase the zombie move speed
		level.zombie_move_speed = level.round_number * level.zombie_vars["zombie_move_speed_multiplier"];
		level.round_number++;
	}
}

round_spawn_failsafe_hook()
{
	printf( "round_spawn_failsafe_hook" );
	self endon("death");//guy just died

	//////////////////////////////////////////////////////////////
	//FAILSAFE "hack shit"  DT#33203
	//////////////////////////////////////////////////////////////
	prevorigin = self.origin;
	while(1)
	{
		if( !level.zombie_vars["zombie_use_failsafe"] )
		{
			return;
		}

		if ( is_true( self.ignore_round_spawn_failsafe ) )
		{
			return;
		}

		wait( 30 );

		//if i've torn a board down in the last 8 seconds, just 
		//wait 30 again.
		if ( isDefined(self.lastchunk_destroy_time) )
		{
			if ( (GetTime() - self.lastchunk_destroy_time) < 8000 )
				continue; 
		}

		//fell out of world
		if ( self.origin[2] < level.zombie_vars["below_world_check"] )
		{
			if(is_true(level.put_timed_out_zombies_back_in_queue ) && !flag("dog_round") )
			{
				level.zombie_total++;
			}

			self dodamage( self.health + 100, (0,0,0) );				
			break;
		}

		//hasnt moved 24 inches in 30 seconds?	
		if ( DistanceSquared( self.origin, prevorigin ) < 576 ) 
		{
			counted_as_respawner = true; // Strat Tester: count bleedouts

			//add this zombie back into the spawner queue to be re-spawned
			if(is_true(level.put_timed_out_zombies_back_in_queue ) && !flag("dog_round"))
			{
				//only if they have crawled thru a window and then timed out
				if(!self.ignoreall && !is_true(self.nuked) && !is_true(self.marked_for_death))
				{
					level.zombie_total++;
				}
				else // Strat Tester: count bleedouts
				{
					counted_as_respawner = false;
				}
			}
			
			//add this to the stats even tho he really didn't 'die' 
			level.zombies_timeout_playspace++;

			// Strat Tester: count bleedouts
			if ( !counted_as_respawner )
			{
				level._st_round_kills++;
			}

			// DEBUG HACK
			self dodamage( self.health + 100, (0,0,0) );
			break;
		}

		prevorigin = self.origin;
	}

	//////////////////////////////////////////////////////////////
	//END OF FAILSAFE "hack shit"
	//////////////////////////////////////////////////////////////
}

round_pause_hook( delay )
{
	if ( !IsDefined( delay ) )
	{
		delay = 30;
	}

	level.countdown_hud = create_counter_hud();
	level.countdown_hud.horzAlign = "center";
	level.countdown_hud.vertAlign = "top";
	level.countdown_hud.color = ( 1, 1, 1 );
	level.countdown_hud.alpha = 1;
	level.countdown_hud SetValue( delay );
	level.countdown_hud FadeOverTime( 2.0 );
	wait 2;

	level.countdown_hud.color = ( 0.21, 0, 0 );
	level.countdown_hud FadeOverTime( 3.0 );
	wait 3;

	while ( delay >= 1 )
	{
		wait 1;
		delay--;
		level.countdown_hud SetValue( delay );
	}

	players = GetPlayers();
	for ( i = 0; i < players.size; i++ )
	{
		players[i] playlocalsound( "zmb_perks_packa_ready" );
	}

	level.countdown_hud FadeOverTime( 1.0 );
	level.countdown_hud.color = ( 1, 1, 1 );
	level.countdown_hud.alpha = 0;
	wait 1;

	level.countdown_hud destroy_hud();
}

ai_calculate_health_hook( round_number )
{
	level.zombie_health = level.zombie_vars[ "zombie_health_start" ];

	insta_rounds = GetDvar( "st_insta_round" );

	if ( insta_rounds == "on" )
	{
		return;
	}

	if ( insta_rounds == "off" )
	{
		round_number = 162;
	}

	for ( i = 2; i <= round_number; i++ )
	{
		// After round 10, get exponentially harder
		if ( i >= 10 )
		{
			level.zombie_health += Int( level.zombie_health * level.zombie_vars[ "zombie_health_increase_multiplier" ] ); 
		}
		else
		{
			level.zombie_health = Int( level.zombie_health + level.zombie_vars[ "zombie_health_increase" ] ); 
		}
	}
}