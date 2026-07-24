#include maps\_utility;
#include common_scripts\utility;

init_dvar( name, value, watcher )
{
    if ( GetDvar( name ) == "" )
	{
        SetDvar( name, value );
	}

    if ( IsDefined( watcher ) )
	{
		enableDvarChangedNotify( name ); // plutonium specific builtin
        register_dvar_watcher( name, watcher );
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

register_dvar_watcher( name, callback )
{
    if ( !IsDefined( level._st_dvar_watchers ) )
    {
        level._st_dvar_watchers = [];
    }

    data = SpawnStruct();
    data.callback = callback;
    level._st_dvar_watchers[ ToLower( name ) ] = data;
}

get_dvar_watcher_data( name )
{
    return level._st_dvar_watchers[ ToLower( name ) ];
}

dvar_watcher()
{
	for ( ;; )
    {
        // plutonium specific notify
        level waittill( "dvar_changed", dvar_name, new_value, old_value, being_registered, was_latched );

        data = get_dvar_watcher_data( dvar_name );
        if ( !IsDefined( data ) )
        {
            continue;
        }

        callback = data.callback;
        if ( IsDefined( callback ) )
        {
            [[ callback ]]( new_value );
        }
    }
}