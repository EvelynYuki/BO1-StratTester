#include maps\_utility;
#include common_scripts\utility;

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
	return level.zombie_total + [[ getFunction( "maps/_zombiemode_utility", "get_enemy_count" ) ]]();
}

/*
	Useful for Der Riese, the more dog spawns that are active, the faster a player can play.
	Credit: FurretCanWalk
*/
get_active_dog_spawn_count()
{
	keys = GetArrayKeys( level.zones );
	players = get_players();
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

get_wonder_weapon()
{
    switch ( level.script )
    {
        case "zombie_theater":
        case "zombie_cosmodrome":
        case "zombie_cod5_prototype":
            return "thundergun_zm";
        
		case "zombie_pentagon":
        case "zombie_cod5_asylum":
            return "ray_gun_zm";
        
		case "zombie_coast":
            return "humangun_zm";
        
		case "zombie_temple":
            return "shrink_ray_zm";
        
		case "zombie_moon":
            return "microwavegundw_zm";
        
		case "zombie_cod5_sumpf":
        case "zombie_cod5_factory":
            return "tesla_gun_zm";
    }
}

finish_round()
{
    level endon("end_game");

	if ( IsDefined( level.on_the_moon ) && !is_true( level.on_the_moon ) )
	{
		return;
	}

	level.zombie_total = 0;
	test_ent = undefined;

	ai = GetAiSpeciesArray( "axis" );
	for ( i = 0; i < ai.size; i++ )
	{
		if ( !IsDefined( ai[i].animname ) )
		{
			continue;
		}

		switch ( ai[i].animname )
		{
			case "director_zombie":
			case "ape_zombie":
			case "monkey_zombie":
			case "zombie_dog":
			case "thief_zombie":
			case "astro_zombie":
				is_special = true;
				break;
			default:
				is_special = false;
		}

		if ( !is_true( is_special ) )
		{
			damage = ai[i].health + 666;

			if ( damage < 150 || damage > 2147483647 )
			{
				damage = 2147483647;
			}

			ai[i] DoDamage( damage, ai[i].origin );

			if ( IsAlive( ai[ i ] ) )
			{
				test_ent = ai[i];
			}
		}
	}
}

nullstub()
{
}