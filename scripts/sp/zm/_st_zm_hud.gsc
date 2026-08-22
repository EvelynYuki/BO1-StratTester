#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_utility;

init_hud()
{
	level._st_hud = [];
	level._st_bleedouts = [];

	// campaign
	
	// dead ops arcade
	
	// zombies
	level._st_hud[ level._st_hud.size ] = ::seconds_per_horde;
	level._st_hud[ level._st_hud.size ] = ::active_dog_spawns;
	level._st_hud[ level._st_hud.size ] = ::zombie_counter;
	level._st_hud[ level._st_hud.size ] = ::current_zone;
	level._st_hud[ level._st_hud.size ] = ::health_bar;
	level._st_hud[ level._st_hud.size ] = ::kills_per_shot;

	level._st_round_over = false;

	scripts\sp\_st_callbacks::register_callback( "start_of_round", ::round_start_callback );
	scripts\sp\_st_callbacks::register_callback( "end_of_round", ::round_end_callback );

	level thread game_timer();
	level thread round_timer();
}

init_player_hud()
{
	for ( i = 0; i < level._st_hud.size; i++ )
	{
		self thread [[ level._st_hud[i] ]]();
	}

	self thread wonder_weapon_shots_watcher();
}

round_start_callback()
{
	level._st_round_kills = 0;
	level._st_round_over = false;
	level._st_round_start_time = Int( GetTime() / 1000 );

	players = GetPlayers();
	for ( i = 0; i < players.size; i++ )
	{
		players[i].wonder_weapon_shots = 0;
		players[i].wonder_weapon_kills = 0;	
	}
}

round_end_callback()
{
	level._st_round_over = true;
	level._st_round_end_time = Int( GetTime() / 1000 );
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

		name = [[ getFunction( "maps/_zombiemode_utility", "get_current_zone" ) ]]();

		if ( !IsDefined( name ) || current_name == name )
		{
			continue;
		}

		current_name = name;

		self send_message_to_csc( "hud_anim_handler", "hud_zone_name_out" );
		wait .25;
		self SetClientDvar( "st_hud_zone_name", "mod_" + level.script + "_" + name );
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

		zombies = scripts\sp\zm\_st_zm_utility::get_zombie_count();
		if ( prev_zombies == zombies )
		{
			continue;
		}

		prev_zombies = zombies;
		self SetClientDvar( "st_hud_zombie_counter_value", zombies );
	}
}

seconds_per_horde()
{
	level endon( "end_game" );

	level._st_round_start_time = 0;
	level._st_round_end_time = 0;
	level._st_round_kills = 0;

	while ( true )
	{
		wait_network_frame();

		kills_this_round = level._st_round_kills; // actual kills, not distance despawners or bleedouts
		hordes_killed = kills_this_round / 24;
		round_time = Int( GetTime() / 1000 ) - level._st_round_start_time;

		// the round is over
		if ( is_true( level._st_round_over ) )
		{
			round_time = level._st_round_end_time - level._st_round_start_time;
		}

		sph = 0;
		if ( hordes_killed > 0 )
		{
			sph = Int( round_time / hordes_killed * 100 ) / 100;
		}

		self SetClientDvar( "st_hud_sph_value", sph );
	}
}

active_dog_spawns()
{
	self endon( "disconnect" );
	
	prev_count = -1;

	while ( true )
	{
		wait_network_frame();

		count = scripts\sp\zm\_st_zm_utility::get_active_dog_spawn_count();
		if ( prev_count == count )
		{
			continue;
		}

		prev_count = count;
		self SetClientDvar( "st_hud_active_dog_spawns_value", count );
	}
}

kills_per_shot()
{
	level endon( "end_game" );

	prev_average = 0;

	for ( ;; )
	{
		wait_network_frame();

		average = 0;
		if ( self.wonder_weapon_kills > 0 && self.wonder_weapon_shots > 0 )
		{
			average = Int( self.wonder_weapon_kills / self.wonder_weapon_shots * 100 ) / 100; // only 2 decimal places
		}

		if ( average == prev_average )
		{
			continue;
		}

		prev_average = average;
		self SetClientDvar( "st_hud_kills_per_shot", average );
	}
}

wonder_weapon_shots_watcher()
{
	self.wonder_weapon_shots = 0;
	self.wonder_weapon_kills = 0;

	for ( ;; )
	{
		self waittill( "weapon_fired", weapon );

		if ( weapon == "thundergun_zm" || weapon == "thundergun_upgraded_zm" ||
			weapon == "tesla_gun_zm" || weapon == "tesla_gun_upgraded_zm" ||
			weapon == "microwavegun_zm" || weapon == "microwavegun_upgraded_zm" )
		{
			self.wonder_weapon_shots++;
		}
	}
}