#include maps\_utility;
#include common_scripts\utility;

excavator_watcher()
{
	level endon( "intermission" );

	level._st_excavators = [];
	level._st_excavators[ "st_digger_bio" ] = "biodome";
	level._st_excavators[ "st_digger_t6" ] = "teleporter";
	level._st_excavators[ "st_digger_t11" ] = "hangar";

	flag_wait( "power_on" );

	while ( true )
	{
		wait 1;

		keys = GetArrayKeys( level._st_excavators );
		for ( i = 0; i < keys.size; i++ )
		{
			if ( GetDvar( keys[i] ) == "1" )
			{
				[[ getFunction( "maps/zombie_moon_digger", "digger_activate" ) ]]( level._st_excavators[ keys[i] ] );
			}
		}
	}
}