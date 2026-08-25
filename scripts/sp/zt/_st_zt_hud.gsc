#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_utility;

zt_init_hud()
{
	level._st_round_over = false;

    level thread zt_game_timer();
	level thread zt_round_timer();
}

zt_game_timer()
{
	level endon( "end_the_game" );
	level waittill( "fade_in_complete" );

	start_time = Int( GetTime() / 1000 );

	while ( true )
	{
		wait_network_frame();
		total_time = Int( GetTime() / 1000 ) - start_time;
		set_timer( "st_hud_game_timer_value", total_time );
	}
}

zt_round_timer()
{
	level endon( "end_the_game" );
	level waittill( "fade_in_complete" );

	while ( true )
	{
        wait 0.05;

        if ( !flag( "round_is_active" ) )
        {
            continue;
        }

		start_time = Int( GetTime() / 1000 );

		while ( true )
		{
			wait_network_frame();

            zombies = GetAISpeciesArray( "axis", "all" );
            if ( zombies.size == 0 )
            {
                break;
            }

			round_time = Int( GetTime() / 1000 ) - start_time;
			set_timer( "st_hud_round_timer_value", round_time );
		}
	}
}