#include maps\_utility;
#include common_scripts\utility;

init_excluded_blockers()
{
    level._st_excluded_blockers = [];
    level._st_excluded_blockers[ "doors" ] = [];
    level._st_excluded_blockers[ "debris" ] = [];

    // for now, these are the original blocker setups that were in 2.4
    // in the future, perhaps let players pick which doors they want open or not?

    level._st_excluded_blockers[ "doors" ][ "zombie_theater" ] =        array( "alley_door2", "backstage_door", "vip_top_door" );
    level._st_excluded_blockers[ "doors" ][ "zombie_cosmodrome" ] =     array( "pf41_auto2223", "pf41_auto2743", "pf41_auto2737" );
    level._st_excluded_blockers[ "doors" ][ "zombie_coast" ] =          array( "pf23_auto1", "pf23_auto2" );
    level._st_excluded_blockers[ "doors" ][ "zombie_temple" ] =         array( "cave01_to_cave02_door" );
    level._st_excluded_blockers[ "doors" ][ "zombie_moon" ] =           array( "pf1344_auto365" );
    level._st_excluded_blockers[ "doors" ][ "zombie_cod5_asylum" ] =    array( "auto228", "auto76" );
    level._st_excluded_blockers[ "doors" ][ "zombie_cod5_sumpf" ] =     array( "nw_hut_blocker", "attic_blocker" );

    level._st_excluded_blockers[ "debris" ][ "zombie_coast" ] =         array( "shipfront_bottom_debris", "beach_debris" );
    level._st_excluded_blockers[ "debris" ][ "zombie_temple" ] =        array( "cave03_to_power_door" );
    level._st_excluded_blockers[ "debris" ][ "zombie_cod5_asylum" ] =   array( "north_upstairs_blocker" );
    level._st_excluded_blockers[ "debris" ][ "zombie_cod5_sumpf" ] =    array( "upstairs_blocker" );
    level._st_excluded_blockers[ "debris" ][ "zombie_cod5_factory" ] =  array( "warehouse_stair_door_01" );
}

open_blockers()
{
    SetDvar( "zombie_unlock_all", "1" ); // so we don't lose points

    open_doors();
    open_debris();
    open_airlocks();
    open_windows();

    SetDvar( "zombie_unlock_all", "0" );
}

open_doors()
{
    if ( GetDvar( "st_open_doors" ) == "0" )
    {
        return;
    }

    doors = GetEntArray( "zombie_door", "targetname" );
    for ( i = 0; i < doors.size; i++ )
    {
        exclude_door = false;

        if ( IsDefined( level._st_excluded_blockers["doors"][ level.script ] ) )
        {
            map_excluded_doors = level._st_excluded_blockers[ "doors" ][ level.script ];
            for ( j = 0; j < map_excluded_doors.size; j++ )
            {
                if ( doors[i].target == map_excluded_doors[j] )
                {
                    exclude_door = true;
                    break;
                }
            }
        }

        if ( is_true( exclude_door ) )
        {
            continue;
        }

        doors[i] notify( "trigger", get_players()[0], true );
        wait 0.05;
    }
}

open_debris()
{
    if ( GetDvar( "st_open_doors" ) == "0" )
    {
        return;
    }

    debris = GetEntArray( "zombie_debris", "targetname" );
    for ( i = 0; i < debris.size; i++ )
    {
        exclude_debris = false;

        if ( IsDefined( level._st_excluded_blockers[ "debris" ][ level.script ] ) )
        {
            map_excluded_debris = level._st_excluded_blockers[ "debris" ][ level.script ];
            for ( j = 0; j < map_excluded_debris.size; j++ )
            {
                if ( debris[i].target == map_excluded_debris[j] )
                {
                    exclude_debris = true;
                    break;
                }
            }
        }

        if ( is_true( exclude_debris ) )
        {
            continue;
        }

        debris[i] notify( "trigger", get_players()[0], true );
        wait 0.05;
    }
}

open_airlocks()
{
    if ( GetDvar( "st_open_doors" ) == "0" )
    {
        return;
    }

    if ( level.script != "zombie_moon" )
    {
        return;
    }

    airlocks = GetEntArray( "zombie_airlock_buy", "targetname" );
    for ( i = 0; i < airlocks.size; i++ )
    {
        airlocks[i] notify( "trigger", get_players()[0], true );
        wait 0.05;
    }
}

open_windows()
{
    if ( !IsDefined( level.exterior_goals ) || GetDvar( "st_open_windows" ) == "0" )
    {
        return;
    }

	for ( i = 0; i < level.exterior_goals.size; i++ )
	{
		level.exterior_goals[i] thread destroy_window_chunks();
	}
}

destroy_window_chunks()
{
	if ( !IsDefined( self.barrier_chunks ) )
	{
		return;
	}

	for ( i = 0; i < self.barrier_chunks.size; i++ )
	{
		chunk = self.barrier_chunks[i];

		if ( chunk [[ getFunction( "maps/_zombiemode_utility", "get_chunk_state" ) ]]() == "destroyed" )
		{
			continue;
		}

		level thread [[ getFunction( "maps/_zombiemode_blockers", "remove_chunk" ) ]]( chunk, self, true );

        // has to wait twice here, otherwise you'll encounter a g_spawn error from too many sounds played
        wait_network_frame();
        wait 0.05;
	}

	if ( IsDefined( self.clip ) )
	{
		self.clip ConnectPaths();
	}
}