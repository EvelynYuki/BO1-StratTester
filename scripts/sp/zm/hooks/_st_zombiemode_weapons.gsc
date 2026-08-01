#include maps\_utility;
#include common_scripts\utility;

treasure_chest_ChooseWeightedRandomWeapon_hook( player )
{
    // Strat Tester: give the wonder weapon every single time
    if ( GetDvar( "st_perfect_trades" ) == "1" )
    {
        return scripts\sp\zm\_st_zm_utility::get_wonder_weapon();
    }

	func = getFunction( "maps/_zombiemode_weapons", "treasure_chest_ChooseWeightedRandomWeapon" );
	disableDetourOnce( func );
	return [[ func ]]( player );
}