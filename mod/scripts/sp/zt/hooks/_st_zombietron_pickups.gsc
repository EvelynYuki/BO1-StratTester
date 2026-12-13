#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_hooks;

spawn_mines_hook()
{
	[[ getFunction( "maps/_zombietron_pickups", "clear_mines" ) ]]();

	if ( GetDvar( "st_zt_spawn_poles" ) == "0" )
	{
		return;
	}

    invoke_replaced_func( "maps/_zombietron_pickups", "spawn_mines" );
}