#include maps\_utility;
#include common_scripts\utility;

player_teleporting_hook( index )
{
	time_since_last_teleport = GetTime() - level.teleport_time;

	[[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_pad_start_exploder" ) ]]( index );
	exploder( 105 );
	ClientNotify( "tpw" + index );

	self thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_pad_player_fx" ) ]]( level.teleport_delay );
	self thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_2d_audio" ) ]]();

	// Activate the TP zombie kill effect
	self thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_nuke" ) ]]( 20, 300 );
	wait( level.teleport_delay );
	self notify( "fx_done" );

	[[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_pad_end_exploder" ) ]]( index );
	self [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_players" ) ]]();
	ClientNotify( "tpc" + index );

	if ( level.is_cooldown == false )
	{
		thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "pad_manager" ) ]]();
	}

	wait( 2.0 );
	ss = getstruct( "teleporter_powerup", "targetname" );
	if ( IsDefined( ss ) )
	{
		ss thread [[ getFunction( "maps/_zombiemode_powerups", "special_powerup_drop" ) ]]( ss.origin );
	}

	if ( time_since_last_teleport < 60000 && level.active_links == 3 && level.round_number > 20 )
	{
		thread [[ getFunction( "maps/_zombiemode_utility", "play_sound_2d" ) ]]( "sam_nospawn" );
	}

	level.teleport_time = GetTime();
}