/*
    Safe replacement of any function in a loaded script.
*/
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

/*
    Disables the replacement of a replaced function once.
    Usecase would be making a quick change in the top of a function and then letting it continue as normal.
    self is just in case, can be undefined though.
*/
invoke_replaced_func( script_name, func_name, args )
{
    if ( !IsDefined( args ) )
    {
        args = [];
    }

    func = getFunction( script_name, func_name );

    if ( !IsDefined( func ) )
    {
        printf( "ERROR: ^1Tried to invoke undefined func '" + script_name + "::" + func_name + "'" );
    }

    disableDetourOnce( func );

    switch ( args.size )
    {
        case 0:
            [[ func ]]();
            break;
        case 1:
            [[ func ]]( args[0] );
            break;
        case 2:
            [[ func ]]( args[0], args[1] );
            break;
        case 3:
            [[ func ]]( args[0], args[1], args[2] );
            break;
    }
}