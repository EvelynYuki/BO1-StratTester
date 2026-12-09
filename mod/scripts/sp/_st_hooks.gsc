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

invoke_replaced_func( script_name, func_name, arg1, arg2, arg3 )
{
    func = getFunction( script_name, func_name );

    if ( !IsDefined( func ) )
    {
        printf( "ERROR: ^1Tried to invoke undefined func '" + script_name + "::" + func_name + "'" );
        return undefined;
    }

    disableDetourOnce( func );

    if ( IsDefined( arg3 ) )
    {
        return self [[ func ]]( arg1, arg2, arg3 );
    }
    else if ( IsDefined( arg2 ) )
    {
        return self [[ func ]]( arg1, arg2 );
    }
    else if ( IsDefined( arg1 ) )
    {
        return self [[ func ]]( arg1 );
    }

    return self [[ func ]]();
}