#include maps\_utility;
#include common_scripts\utility;

watch_for_new_box_location()
{
	level waittill( "fade_introblack" );

	for ( ;; )
	{
		if ( GetDvar( "st_" + level.script + "_boxlocation" ) != "" )
		{			
			level.chests[ level.chest_index ] hide_current_chest();
			level.chest_accessed = 0;

			choose_next_chest_location();

			level.chests[ level.chest_index ] [[ getFunction( "maps/_zombiemode_weapons", "show_chest" ) ]]();
			level.chests[ level.chest_index ] [[ getFunction( "maps/_zombiemode_weapons", "hide_rubble" ) ]]();
		}

		wait 1;
	}
}

choose_next_chest_location()
{
	for ( i = 0; i < level.chests.size; i++ )
	{
		if ( level.chests[i].script_noteworthy == GetDvar( "st_" + level.script + "_boxlocation" ) )
		{
			level.chest_index = i;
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

	self [[ getFunction( "maps/_zombiemode_weapons", "show_chest" ) ]]();
	self [[ getFunction( "maps/_zombiemode_weapons", "hide_rubble" ) ]]();
}