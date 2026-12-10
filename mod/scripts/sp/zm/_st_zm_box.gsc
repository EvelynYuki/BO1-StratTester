#include maps\_utility;
#include common_scripts\utility;

on_location_changed()
{
	if ( GetDvar( "st_" + level.script + "_boxlocation" ) == "" )
	{
		return;
	}

	level thread change_box_location(); // threaded since hide_current_chest can block the rest of the dvar_changed queue
}

change_box_location()
{
	level.chests[ level.chest_index ] hide_current_chest();
	level.chest_accessed = 0;

	choose_next_chest_location();

	level.chests[ level.chest_index ] [[ getFunction( "maps/_zombiemode_weapons", "show_chest" ) ]]();
	level.chests[ level.chest_index ] [[ getFunction( "maps/_zombiemode_weapons", "hide_rubble" ) ]]();
}

choose_next_chest_location()
{
	for ( i = 0; i < level.chests.size; i++ )
	{
		printf( level.chests[i].script_noteworthy );

		if ( level.chests[i].script_noteworthy == GetDvar( "st_" + level.script + "_boxlocation" ) )
		{
			level.chest_index = i;
			printf( "switching to ", i );
			break;
		}
	}

	SetDvar( "st_" + level.script + "_boxlocation", "" );
}

hide_current_chest()
{
	// wait for box to close before moving it -> could cause bugs if you hide it when open
	while ( ( IsDefined( self._box_open ) && is_true( self._box_open ) ) || flag( "moving_chest_now" ) )
	{
		wait 0.05;
	}

	self SetVisibleToAll();
	self [[ getFunction( "maps/_zombiemode_weapons", "hide_chest" ) ]]();
	self [[ getFunction( "maps/_zombiemode_weapons", "hide_rubble" ) ]]();
}