#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

player_teleporting_hook( index )
{
	time_since_last_teleport = GetTime() - level.teleport_time;

	// begin the teleport
	// add 3rd person fx
	[[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_pad_start_exploder" ) ]]( index );

	// play startup fx at the core
	exploder( 105 );

	//AUDIO
	ClientNotify( "tpw" + index );

	// start fps fx
	self thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_pad_player_fx" ) ]]( level.teleport_delay );
	
	//AUDIO
	self thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_2d_audio" ) ]]();

	// Activate the TP zombie kill effect
	self thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_nuke" ) ]]( 20, 300 );	// Max 20 zombies and range 300

	// wait a bit
	wait( level.teleport_delay );

	// end fps fx
	self notify( "fx_done" );

	// add 3rd person beam fx
	[[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_pad_end_exploder" ) ]]( index );

	// teleport the players
	self [[ getFunction( "maps/zombie_cod5_factory_teleporter", "teleport_players" ) ]]();

	//AUDIO
	ClientNotify( "tpc" + index );

	// only need this if it's not cooling down
	if ( level.is_cooldown == false )
	{
		thread [[ getFunction( "maps/zombie_cod5_factory_teleporter", "pad_manager" ) ]]();
	}

	// Now spawn a powerup goodie after a few seconds
	wait( 2.0 );
	ss = getstruct( "teleporter_powerup", "targetname" );
	if ( IsDefined( ss ) )
	{
		ss thread maps\_zombiemode_powerups::special_powerup_drop(ss.origin);
	}

	// Special for teleporting too much.  The Dogs attack!
	if ( time_since_last_teleport < 60000 && level.active_links == 3 && level.round_number > 20 )
	{
		//iprintlnbold( "Samantha Sez: No Powerup For You!" );
		thread play_sound_2d( "sam_nospawn" );
	}

	level.teleport_time = GetTime();
}