#include maps\_utility;
#include common_scripts\utility;

create_spawner_list_hook( zkeys )
{
    level.enemy_spawns = [];
    level.enemy_dog_locations = [];
    level.zombie_rise_spawners = [];
    level.spawners_to_remove = [];

    for ( z = 0; z < zkeys.size; z++ )
    {
        zone = level.zones[ zkeys[z] ];

        if ( zone.is_enabled && zone.is_active )
        {
            if ( isdefined( level.random_spawners ) && level.random_spawners == true )
            {
                if ( isdefined( zone.num_spawners ) && zone.spawners.size > zone.num_spawners )
                {
                    window_option1 = GetDvar( "st_zombie_pentagon_disabled_window1" );
                    window_option2 = GetDvar( "st_zombie_pentagon_disabled_window2" );

                    if ( window_option1 == "conference_ne" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2775";
                    }
                    else if ( window_option1 == "conference_nw" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2770";
                    }
                    else if ( window_option1 == "conference_se" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2779";
                    }
                    else if ( window_option1 == "conference_sw" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2769";
                    }
                    else if ( window_option1 == "hallway_e" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2774";
                    }
                    else if ( window_option1 == "hallway_w" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2773";
                    }

                    if ( window_option2 == "conference_ne" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2775";
                    }
                    else if ( window_option2 == "conference_nw" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2770";
                    }
                    else if ( window_option2 == "conference_se" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2779";
                    }
                    else if ( window_option2 == "conference_sw" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2769";
                    }
                    else if ( window_option2 == "hallway_e" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2774";
                    }
                    else if ( window_option2 == "hallway_w" )
                    {
                        level.spawners_to_remove[level.spawners_to_remove.size] = "auto2773";
                    }

                    if ( level.spawners_to_remove.size > 0 )
                    {
                        for ( i = 0; i < zone.spawners.size; i++ )
                        {
                            if ( zone.spawners[i].target == level.spawners_to_remove[0] )
                            {
                                zone.spawners = array_remove( zone.spawners, zone.spawners[i] );
                            }

                            if ( level.spawners_to_remove.size == 2 )
                            {
                                if ( zone.spawners[i].target == level.spawners_to_remove[1] )
                                {
                                    zone.spawners = array_remove( zone.spawners, zone.spawners[i] );
                                }
                            }
                        }
                    }
                    else
                    {
                        while ( zone.spawners.size > zone.num_spawners )
                        {
                            i = RandomIntRange( 0, zone.spawners.size );
                            zone.spawners = array_remove( zone.spawners, zone.spawners[i] );
                        }
                    }
                }
            }

            for ( x = 0; x < zone.spawners.size; x++ )
            {
                if ( zone.spawners[x].is_enabled )
                {
                    if ( GetDvar( "st_novas_active" ) == "0" )
                    {
                        if ( zone.spawners[x].script_noteworthy != "quad_zombie_spawner" )
                        {
                            level.enemy_spawns[level.enemy_spawns.size] = zone.spawners[x];
                        }
                    }
                    else
                    {
                        level.enemy_spawns[level.enemy_spawns.size] = zone.spawners[x];
                    }
                }
            }

            for ( x = 0; x < zone.dog_locations.size; x++ )
            {
                if ( zone.dog_locations[x].is_enabled )
                {
                    level.enemy_dog_locations[level.enemy_dog_locations.size] = zone.dog_locations[x];
                }
            }

            for ( x = 0; x < zone.rise_locations.size; x++ )
            {
                if ( zone.rise_locations[x].is_enabled )
                {
                    level.zombie_rise_spawners[level.zombie_rise_spawners.size] = zone.rise_locations[x];
                }
            }
        }
    }
}