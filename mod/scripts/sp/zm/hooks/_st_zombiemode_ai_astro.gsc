#include maps\_utility;
#include common_scripts\utility;

astro_zombie_manager_hook()
{
	self notify( "astro_manager_end" );
	self endon( "astro_manager_end" );

	flag_wait( "all_players_connected" );

	spawner = GetEnt( "astronaut_zombie", "targetname" );

	while ( true )
	{
		if ( !is_true( level.on_the_moon ) )
		{
			wait( 0.5 );
			continue;
		}

        temp_astro = GetEnt( "astronaut_zombie_ai", "targetname" );

		// Strat Tester: don't spawn multiple astronauts on the map
        if ( IsDefined( temp_astro ) )
        {
            wait 0.5;
            continue;
        }

		// Strat Tester: automatically spawn the astronaut when they enable it
		if ( [[ getFunction( "maps/_zombiemode_ai_astro", "astro_zombie_can_spawn" ) ]]() && GetDvar( "st_astro_active" ) == "1" )
		{
			astro = spawner [[ getFunction( "maps/_zombiemode_ai_astro", "astro_zombie_spawn" ) ]]();
			if ( !spawn_failed( astro ) )
			{
				break;
			}

			wait_network_frame();
		}

		wait( 0.5 );
	}
}