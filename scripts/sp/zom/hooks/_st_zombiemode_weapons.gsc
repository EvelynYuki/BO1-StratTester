#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

#include scripts\sp\zom\_st_hooks;
#include scripts\sp\zom\_st_utility;

treasure_chest_ChooseWeightedRandomWeapon_hook( player )
{
    if ( GetDvar( "st_perfect_trades" ) == "1" )
    {
        return get_wonder_weapon();
    }

    args = array( player );
    return invoke_replaced_func( "maps/_zombiemode_weapons", "treasure_chest_ChooseWeightedRandomWeapon", args );
}