#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

/*
	Formatter for raw seconds, useful for the timers.
*/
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