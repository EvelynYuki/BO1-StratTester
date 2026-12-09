#include maps\_utility;
#include common_scripts\utility;

moon_round_think_func_hook()
{
    // Strat Tester: override the round and other variables
	scripts\sp\zm\_st_zm::pre_round_think();

    // VANILLA (gsc-tool formatted though)
    for ( ;; )
    {
        maxreward = 50 * level.round_number;

        if ( maxreward > 500 )
        {
            maxreward = 500;
        }

        level.zombie_vars["rebuild_barrier_cap_per_round"] = maxreward;
        level.pro_tips_start_time = GetTime();
        level.zombie_last_run_time = GetTime();
        level thread [[ getFunction( "maps/_zombiemode_audio", "change_zombie_music" ) ]]( "round_start" );

        if ( level.moon_startmap == true )
        {
            level.moon_startmap = false;
            level thread [[ getFunction( "maps/_zombiemode", "play_level_start_vox_delayed" ) ]]();
            wait 3;
        }
        else
        {
            [[ getFunction( "maps/_zombiemode", "chalk_one_up" ) ]]();
        }

        [[ getFunction( "maps/_zombiemode_powerups", "powerup_round_start" ) ]]();
        players = get_players();
        array_thread( players, getFunction( "maps/_zombiemode_blockers", "rebuild_barrier_reward_reset" ) );

        if ( !flag( "teleporter_used" ) || level.first_round == true )
        {
            level thread [[ getFunction( "maps/_zombiemode", "award_grenades_for_survivors" ) ]]();
        }

        bbprint( "zombie_rounds: round %d player_count %d", level.round_number, players.size );
        level.round_start_time = gettime();
        level thread [[ level.round_spawn_func ]]();
        level notify( "start_of_round" );
        scripts\sp\_st_callbacks::invoke_callbacks( "start_of_round" );

        if ( flag( "teleporter_used" ) )
        {
            flag_clear( "teleporter_used" );

            if ( level.prev_round_zombies != 0 )
            {
                level.zombie_total = level.prev_round_zombies;
            }
        }

        [[ level.round_wait_func ]]();
        level.first_round = false;
        level notify( "end_of_round" );
        scripts\sp\_st_callbacks::invoke_callbacks( "end_of_round" );

        flag_set( "between_rounds" );
        uploadstats();

        if ( !flag( "teleporter_used" ) )
        {
            level thread [[ getFunction( "maps/_zombiemode_audio", "change_zombie_music" ) ]]( "round_end" );

            if ( 1 != players.size )
            {
                level thread [[ getFunction( "maps/_zombiemode", "spectators_respawn" ) ]]();
            }
        }

        level [[ getFunction( "maps/_zombiemode", "chalk_round_over" ) ]]();
        timer = level.zombie_vars["zombie_spawn_delay"];

        if ( timer > 0.08 )
        {
            level.zombie_vars["zombie_spawn_delay"] = timer * 0.95;
        }
        else if ( timer < 0.08 )
        {
            level.zombie_vars["zombie_spawn_delay"] = 0.08;
        }

        level.zombie_move_speed = level.round_number * level.zombie_vars["zombie_move_speed_multiplier"];

        if ( flag( "teleporter_used" ) )
        {
            if ( level.prev_round_zombies != 0 && !flag( "enter_nml" ) )
            {
                level.round_number = level.nml_last_round;
            }
            else if ( level.game_started == 0 ) // Strat Tester: round_pause when they teleport
            {
                start_delay = GetDvarInt( "st_start_delay" );
                if ( start_delay > 0 )
                {
                    [[ getFunction( "maps/_zombiemode", "round_pause" ) ]]( start_delay );
                }

                level.game_started = 1;
            }
        }
        else
        {
            level.round_number++;
        }

        level notify( "between_round_over" );
        flag_clear( "between_rounds" );
    }
}
