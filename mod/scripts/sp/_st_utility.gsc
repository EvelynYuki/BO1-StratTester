#include maps\_utility;
#include common_scripts\utility;

send_message_to_csc( name, message )
{
	csc_message = name + ":" + message;

	if( IsDefined( self ) && IsPlayer( self ) )
	{
		SetClientSysState( "st_client_system", csc_message, self );
	}
	else
	{
		players = get_players();

		for ( i = 0; i < players.size; i++ )
		{
			SetClientSysState( "st_client_system", csc_message, players[i] );
		}
	}
}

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

nullsub()
{
}