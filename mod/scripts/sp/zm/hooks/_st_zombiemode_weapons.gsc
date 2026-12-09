#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_hooks;

treasure_chest_ChooseWeightedRandomWeapon_hook( player )
{
    // Strat Tester: give the wonder weapon every single time
    if ( GetDvar( "st_perfect_trades" ) == "1" )
    {
        return scripts\sp\zm\_st_zm_utility::get_wonder_weapon();
    }

	return invoke_replaced_func( "maps/_zombiemode_weapons", "treasure_chest_ChooseWeightedRandomWeapon", player );
}