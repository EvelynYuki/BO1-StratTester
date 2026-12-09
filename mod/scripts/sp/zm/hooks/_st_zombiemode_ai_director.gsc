#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_hooks;

director_zombie_spawn_hook()
{
	if ( GetDvar( "st_director_active" ) == "0" )
    {
        return;
    }

    return self invoke_replaced_func( "maps/_zombiemode_ai_director", "director_zombie_spawn" );
}