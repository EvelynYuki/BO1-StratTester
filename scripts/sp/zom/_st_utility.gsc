#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

format_seconds( seconds )
{
	hours = Int( seconds / 3600 );
	minutes = Int( ( seconds - ( hours * 3600 ) ) / 60 );
	seconds = seconds % 60;
	time = "";

	if ( seconds < 10 )
    {
		seconds = "0" + seconds;
	}

	if ( minutes < 10 && hours >= 1 )
    {
		minutes = "0" + minutes;
	}

	if ( hours > 0 )
    {
		time = hours + ":";
	}

	time += minutes + ":" + seconds;
	return time;
}

init_dvar( name, value, watch )
{
    if ( GetDvar( name ) == "" )
	{
        SetDvar( name, value );
	}

	// TODO: use Plutonium's new dvar_changed notify
    if ( is_true( watch ) )
	{
        //level thread watch_dvar( dvar );
	}
}

init_client_dvar( name, value )
{
    if ( !IsDefined( value ) )
	{
        value = "0";
	}

    if ( GetDvar( name ) == "" )
	{
        self SetClientDvar( name, value );
	}
    else
	{
		self SetClientDvar( name, GetDvar( name ) );
	}
}

set_timer( timer_dvar, seconds )
{
	players = get_players();

	for ( i = 0; i < players.size; i++ )
	{
		players[i] SetClientDvar( timer_dvar, format_seconds( seconds ) );
	}
}

/*
	Sends a message to clientscripts, see _st.csc for how this is handled on the client's end.
	Format is <name>:<message>.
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

// self = zombie
did_zombie_bleedout()
{
	for ( i = 0; i < level._st_bleedouts.size; i++ )
	{
		if ( self.entity_num == level._st_bleedouts[ i ] )
		{
			return true;
		}
	}

	return false;
}

get_zombie_count()
{
	return level.zombie_total + get_enemy_count();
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

nullstub()
{
}