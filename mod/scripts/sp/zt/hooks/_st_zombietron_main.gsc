#include maps\_utility;
#include common_scripts\utility;

player_reset_score_hook()
{
    self thread scripts\sp\zt\_st_zt_utility::give_equipment();
    self [[ getFunction( "maps/_zombietron_score", "update_multiplier_bar" ) ]]( 0 );
    self [[ getFunction( "maps/_zombietron_score", "update_hud" ) ]]();
}

begin_game_hook()
{
    level endon( "all_players_dead" );
    players = get_players();

    for ( i = 0; i < players.size; i++ )
    {
        players[i].default_movespeed = 1.0;
        players[i] setmovespeedscale( players[i].default_movespeed );
        players[i] takeallweapons();
        players[i] freezecontrols( true );
        players[i] setclientdvars( "miniscoreboardhide", "0", "player_topDownCamOffset", ( 0, -15, 650 ), "player_TopDownCamAngles", ( 75, 0, 0 ), "player_topDownCamMode", "3" );
        players[i] setclientdvars( "zombietron_discovered", 1 );
    }

    wait 0.5;
    players = get_players();
    players[0] clearclientflag( level._zt_player_cf_show_scores );

    for ( i = 0; i < players.size; i++ )
    {
        players[i] setclientflag( level._zt_player_cf_updateprofile );
        players[i] giveachievement_wrapper( "SP_ZOM_FLAMINGBULL" );
        players[i] freezecontrols( false );
    }

    wait 1;
    players = get_players();

    for ( i = 0; i < players.size; i++ )
    {
        players[i] freezecontrols( false );
    }

    [[ getFunction( "maps/zombietron", "force_game_controller_bindings" ) ]]();
    flag_clear( "all_players_dead" );

    // Strat Tester: set round values
    scripts\sp\zt\_st_zt_utility::set_round();

    while ( 1 )
    {
        if ( level.magical_exit_taken )
        {
            [[ getFunction( "maps/_zombietron_pickups", "clear_all_pickups" ) ]]();

            if ( isdefined( level.magical_exit_armory ) )
            {
                level thread [[ getFunction( "maps/_zombietron_pickups", "spawn_armory" ) ]]();
            }
            else
            {
                level thread [[ getFunction( "maps/_zombietron_pickups", "spawn_bonus_room" ) ]]();
            }

            [[ getFunction( "maps/_zombietron_main", "open_exits" ) ]]();
            level.magical_exit_taken = false;
            level.magical_exit_armory = undefined;
            [[ getFunction( "maps/_zombietron_main", "update_next_arena" ) ]]();
            [[ getFunction( "maps/_zombietron_pickups", "clear_all_pickups" ) ]]();
            [[ getFunction( "maps/_zombietron_pickups", "spawn_mines" ) ]]();
            [[ getFunction( "maps/_zombietron_main", "move_players_to_start" ) ]]();
            level notify( "change_music_state" );
            [[ getFunction( "maps/_zombietron_utility", "fade_in" ) ]]();
            continue;
        }
        else
        {
            level.magical_exit_taken = false;
            level.magical_exit_armory = undefined;
            players = get_players();

            for ( i = 0; i < players.size; i++ )
            {
                players[i] setclientdvar( "cg_drawFriendlyNames", 0 );
                players[i] setstance( "stand" );
            }

            [[ getFunction( "maps/_zombietron_main", "setup_spawn_sequence" ) ]]();
            level thread [[ getFunction( "maps/_zombietron_challenges", "try_to_start_challenge_round" ) ]]( level.round_number );
            [[ getFunction( "maps/_zombietron_main", "round_spawning" ) ]] ();
            [[ getFunction( "maps/_zombietron_utility", "waittill_all_zombies_dead" ) ]]();
            level notify( "all_zombies_dead" );
            players = get_players();

            for ( i = 0; i < players.size; i++ )
            {
                players[i] setclientdvar( "cg_drawFriendlyNames", 1 );
            }

            if ( level.epic_boss_battle == false )
            {
                [[ getFunction( "maps/_zombietron_pickups", "spawn_treasure" ) ]]( level.zombie_vars["zombie_treasure_regular"] );
            }
            else
            {
                [[ getFunction( "maps/_zombietron_pickups", "spawn_treasure" ) ]]( level.zombie_vars["zombie_treasure_boss"] );
            }

            level.round_number++;
            level.arena_round_number++;
            level.zombie_move_speed += level.zombie_vars["zombie_speed_inc"];
            level.zombie_health += level.zombie_vars["zombie_health_inc"];
            [[ getFunction( "maps/_zombietron_main", "end_of_round_cleanup" ) ]]();

            if ( level.arena_round_number <= level.zombie_vars["zombie_arena_rounds"] )
            {
                if ( !isdefined( level.desiredround ) )
                {
                    if ( level.epic_boss_battle == false )
                    {
                        level notify( "APE_TAUNT_GO" );
                    }

                    [[ getFunction( "maps/_zombietron_main", "open_exits" ) ]]();

                    if ( [[ getFunction( "maps/_zombietron_fate", "time_to_choose_fate" ) ]]() )
                    {
                        level.magical_exit_taken = false;
                        level.magical_exit_armory = undefined;
                        level.music_state_fate_round = true;
                        level notify( "change_music_state" );
                        [[ getFunction( "maps/_zombietron_fate", "choose_fate_round" ) ]]();
                    }
                }

                [[ getFunction( "maps/_zombietron_main", "update_next_arena" ) ]]();
            }
            else
            {
                if ( !isdefined( level.desiredround ) )
                {
                    if ( level.epic_boss_battle == false && [[ getFunction( "maps/_zombietron_utility", "is_arena_boss_available" ) ]]() )
                    {
                        level thread play_movie( level.victory_movie, false, true, "victory_movie_go", false, "victory_movie_done", 1.5 );
                        level notify( "change_music_state" );
                        level.epic_boss_battle = true;
                        level.round_number--;
                        [[ getFunction( "maps/_zombietron_spawner", "spawn_the_big_boss" ) ]]();
                        continue;
                    }
                    else
                    {
                        [[ getFunction( "maps/_zombietron_main", "spawn_teleporter" ) ]]( level.epic_boss_battle );
                        level.epic_boss_battle = false;
                        flag_clear( "boss_is_spawned" );
                        [[ getFunction( "maps/_zombietron_main", "update_next_arena" ) ]]();
                        [[ getFunction( "maps/_zombietron_pickups", "clear_all_pickups" ) ]]();
                    }
                }
                else
                {
                    [[ getFunction( "maps/_zombietron_main", "update_next_arena" ) ]]();
                    [[ getFunction( "maps/_zombietron_pickups", "clear_all_pickups" ) ]]();
                }
            }

            [[ getFunction( "maps/_zombietron_pickups", "clear_all_pickups" ) ]]();
            cleanupspawneddynents();
            [[ getFunction( "maps/_zombietron_pickups", "spawn_mines" ) ]]();
            [[ getFunction( "maps/_zombietron_main", "move_players_to_start" ) ]]();

            if ( isdefined( level.desiredround ) && level.round_number >= level.desiredround )
            {
                level.desiredround = undefined;
            }

            level notify( "change_music_state" );
            [[ getFunction( "maps/_zombietron_utility", "fade_in" ) ]]();
        }
    }
}

make_exit_magical_hook( trigger )
{
    level endon( "exit_taken" );
    trigger waittill( "trigger" );

    if ( GetDvar( "st_zt_special_rounds" ) == "0" )
    {
        return;
    }

    level.lastmagical_exit_taken = level.round_number;
    level.magical_exit_taken = true;
    chance = level.zombie_vars["armory_chance"];

    if ( level.round_number >= 20 && !IsDefined( level.lastmagical_armory ) )
    {
        chance = 100;
    }

    if ( level.round_number > 4 && RandomInt( 100 ) < chance )
    {
        level.magical_exit_armory = 1;
        level.lastmagical_armory = level.round_number;
    }
}