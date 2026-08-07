#include scripts\sp\_st_hooks;

coast_spawn_init_delay_hook( director )
{
    if ( GetDvar( "st_director_active" ) == "0" )
    {
        return;
    }

    invoke_replaced_func( "maps/zombie_coast", "coast_spawn_init_delay", director );
}