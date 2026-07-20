#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_utility;

init_hud()
{
	level._st_hud = [];

	// campaign
	
	// dead ops arcade
	
	// zombies
	level._st_hud[ level._st_hud.size ] = ::seconds_per_horde;
	level._st_hud[ level._st_hud.size ] = ::active_dog_spawns;
	level._st_hud[ level._st_hud.size ] = ::zombie_counter;
	level._st_hud[ level._st_hud.size ] = ::current_zone;
	level._st_hud[ level._st_hud.size ] = ::health_bar;

	level._st_round_over = false;

	level thread round_start_watcher();
	level thread round_end_watcher();
	level thread game_timer();
	level thread round_timer();
}

player_hud_init()
{
	for ( ;; )
	{
		level waittill( "st_spawned_player", player );

		if ( IsDefined( player.st_init ) )
		{
			return;
		}

		for ( i = 0; i < level._st_hud.size; i++ )
		{
			player thread [[ level._st_hud[i] ]]();
		}
	}
}

round_start_watcher()
{
	for ( ;; )
	{
		level waittill( "start_of_round" );
		level._st_round_over = false;
	}
}

round_end_watcher()
{
	for ( ;; )
	{
		level waittill( "end_of_round" );
		level._st_round_over = true;
	}
}

game_timer()
{
	level endon( "end_game" );
	level waittill( "fade_introblack" );

	start_time = Int( GetTime() / 1000 );

	while ( true )
	{
		wait_network_frame();
		total_time = Int( GetTime() / 1000 ) - start_time;
		set_timer( "st_hud_game_timer_value", total_time );
	}
}

round_timer()
{
	level endon( "end_game" );
	level waittill( "fade_introblack" );

	while ( true )
	{
		level waittill( "start_of_round" );

		start_time = Int( GetTime() / 1000 );

		while ( !is_true( level._st_round_over ) )
		{
			wait_network_frame();
			round_time = Int( GetTime() / 1000 ) - start_time;
			set_timer( "st_hud_round_timer_value", round_time );
		}
	}
}

health_bar()
{
	self endon( "death" );
	self endon( "disconnect" );

	max_width = 110;

	while ( true )
	{
		wait_network_frame();
		
		health_ratio = self.health / self.maxhealth;
		self SetClientDvar( "st_hud_health_bar_value", self.health );
		self SetClientDvar( "st_hud_health_bar_width", max_width * health_ratio );
	}
}

current_zone()
{
	self endon( "disconnect" );
	
	current_name = " ";

	while ( true )
	{
		wait_network_frame();

		name = get_current_zone();

		if ( !IsDefined( name ) || current_name == name )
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

zombie_counter()
{
	self endon( "disconnect" );
	
	prev_zombies = 0;
	zombies = 0;

	while ( true )
	{
		wait_network_frame();

		zombies = level.zombie_total + get_enemy_count();
		if ( prev_zombies == zombies )
		{
			continue;
		}

		prev_zombies = zombies;
		self SetClientDvar( "st_hud_zombie_counter_value", zombies );
	}
}

// TODO: account for respawners, those should not be counted towards sph
seconds_per_horde()
{
	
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

active_dog_spawns()
{
	self endon( "disconnect" );
	
	prev_count = 0;
	count = 0;

	while ( true )
	{
		wait_network_frame();

		count = get_active_dog_spawn_count();
		if ( prev_count == count )
		{
			continue;
		}

		prev_count = count;
		self SetClientDvar( "st_hud_active_dog_spawns_value", count );
	}
}