#include clientscripts\_utility;

init()
{
	registerSystem( "client_systems", ::client_systems_message_handler );
	register_client_system( "hud_anim_handler", ::hud_message_handler );
}

register_client_system( name, func )
{
	if( !IsDefined( level.client_systems ) )
	{
		level.client_systems = [];
	}

	if ( IsDefined( func ) )
	{
		level.client_systems[ name ] = func;
	}
}

client_systems_message_handler( clientnum, state, oldState )
{
	tokens = StrTok( state, ":" );
	name = tokens[0];
	message = tokens[1];

	if ( IsDefined( level.client_systems ) && IsDefined( level.client_systems[ name ] ) )
	{
		level thread [[ level.client_systems[ name ] ]]( clientnum, message );
	}
}

// MUST MATCH MENU FILE DEFINES
hud_message_handler( clientnum, state )
{
	printf( "Received state \"" + state + "\" from client " + clientnum );

	menu_name = "";
	item_name = "";
	fade_type = "";
	fade_time = 0;

	if ( state == "hud_zone_name_in" )
	{
		menu_name = "zone_name";
		item_name = "zone_name_text";
		fade_type = "fadein";
		fade_time = 250;
	}
	else if ( state == "hud_zone_name_out" )
	{
		menu_name = "zone_name";
		item_name = "zone_name_text";
		fade_type = "fadeout";
		fade_time = 250;
	}

	AnimateUI( clientnum, menu_name, item_name, fade_type, fade_time );
}