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

// runs every callback that has a specific name attached to it
// can be threaded optionally cus theres some instances where we dont want to make the game hang
invoke_callbacks( name, threaded )
{
    if ( !IsDefined( level._st_callbacks[ name ] ) )
    {
        return;
    }

    if ( !IsDefined( threaded ) )
    {
        threaded = false;
    }

    for ( i = 0; i < level._st_callbacks[ name ].size; i++ )
    {
        if ( is_true( threaded ) )
        {
            level thread [[ level._st_callbacks[ name ][i] ]]();
        }
        else
        {
            [[ level._st_callbacks[ name ][i] ]]();
        }
    }
}