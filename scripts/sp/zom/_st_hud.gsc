#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_utility;

init_player_hud()
{
	self thread zone_hud();
}

/*
	Shows the current zone volume that the player is standing in.
*/
zone_hud()
{
	self endon( "disconnect" );
	
	current_name = " ";

	while ( true )
	{
		wait_network_frame();

		name = get_current_zone();

		if ( current_name == name )
		{
			continue;
		}

		current_name = name;

		self send_message_to_csc( "hud_anim_handler", "hud_zone_name_out" );
		wait .25;
		self SetClientDvar( "st_hud_zone_name", name );
		self send_message_to_csc( "hud_anim_handler", "hud_zone_name_in" );
	}
}

// self = timer
set_time( seconds )
{
	players = get_players();

	for ( i = 0; i < players.size; i++ )
	{
		players[i] SetClientDvar( self, format_seconds( seconds ) );
	}
}

/*
	Useful for Der Riese, the more dog spawns that are active, the faster a player can play.
	Credit: FurretCanWalk
*/
get_active_dog_spawn_count()
{
	keys = GetArrayKeys( level.zones );
	players = GetPlayers();
	counted = [];
	spawns = 0;

	for ( z = 0; z < keys.size; z++ )
	{
		if ( !level.zones[ keys[z] ].is_occupied )
		{
			continue;
		}

		akeys = GetArrayKeys( level.zones[ keys[z] ].adjacent_zones );

		for ( k = 0; k < akeys.size; k++ )
		{
			// _zombiemode::round_spawning check
			if ( !level.zones[ akeys[k] ].is_active ||
				level.zones[ akeys[k] ].is_occupied ||
				level.zones[ akeys[k] ].dog_locations.size <= 0 )
			{
				continue;
			}

			for ( i = 0; i < level.enemy_dog_locations.size; i++ )
			{
				if ( IsDefined( counted[i] ) )
				{
					continue;
				}

				// special_dog_spawn has a distance check inside of it
				for ( p = 0; p < players.size; p++ )
				{
					distSquared = DistanceSquared( level.enemy_dog_locations[i].origin, players[p].origin );

					if ( distSquared > ( 400 * 400 ) && distSquared < ( 1000 * 1000 ) )
					{
						counted[i] = true;
						spawns++;
						break;
					}
				}
			}
		}
	}

	return spawns;
}

/*
	Sends messages to clientscripts for processing.
	This is used ONLY on the zone hud for fading in and out.
*/
send_message_to_csc( name, message )
{
	csc_message = name + ":" + message;

	if( IsDefined( self ) && IsPlayer( self ) )
	{
		SetClientSysState( "client_systems", csc_message, self );
	}
	else
	{
		players = get_players();

		for ( i = 0; i < players.size; i++ )
		{
			SetClientSysState( "client_systems", csc_message, players[i] );
		}
	}
}