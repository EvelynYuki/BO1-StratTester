replace_func_safe( script_name, func_name, hook, priority )
{
    func = getFunction( script_name, func_name );

    if ( !IsDefined( priority ) )
    {
        priority = 0;
    }

    if ( !IsDefined( func ) )
    {
        printf( "ERROR: ^1Tried to replace undefined func '" + script_name + "::" + func_name + "'" );
        return;
    }

    replaceFunc( func, hook, priority );
}

invoke_replaced_func( script_name, func_name, arg )
{
    func = getFunction( script_name, func_name );

    if ( !IsDefined( func ) )
    {
        printf( "ERROR: ^1Tried to invoke undefined func '" + script_name + "::" + func_name + "'" );
    }

    disableDetourOnce( func );

    if ( IsDefined( arg ) )
    {
        [[ func ]]( arg );
    }
    else
    {
        [[ func ]]();
    }
}