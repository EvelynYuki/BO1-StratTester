#include maps\_utility;
#include common_scripts\utility;

register_callback( name, callback )
{
    if ( !IsDefined( level._st_callbacks ) )
    {
        level._st_callbacks = [];
    }

    if ( !IsDefined( level._st_callbacks[ name ] ) )
    {
        level._st_callbacks[ name ] = [];
    }

    level._st_callbacks[ name ][ level._st_callbacks[ name ].size ] = callback;
}

// runs every callback with that name
invoke_callbacks( name )
{
    if ( !IsDefined( level._st_callbacks[ name ] ) )
    {
        return;
    }

    for ( i = 0; i < level._st_callbacks[ name ].size; i++ )
    {
        [[ level._st_callbacks[ name ][i] ]]();
    }
}