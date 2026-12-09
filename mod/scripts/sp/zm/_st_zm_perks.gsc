#include maps\_utility;
#include common_scripts\utility;

init_perk_setups()
{
    level._st_perk_setups = [];
    
    level._st_perk_setups[ "zombie_theater" ] =         array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload" );
    level._st_perk_setups[ "zombie_pentagon" ] =        array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload", "specialty_rof" );
    level._st_perk_setups[ "zombie_cosmodrome" ] =      array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload", "specialty_additionalprimaryweapon", "specialty_longersprint", "specialty_flakjacket" );
    level._st_perk_setups[ "zombie_coast" ] =           array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload", "specialty_additionalprimaryweapon", "specialty_longersprint", "specialty_rof", "specialty_flakjacket", "specialty_deadshot" );
    level._st_perk_setups[ "zombie_temple" ] =          array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload", "specialty_additionalprimaryweapon", "specialty_longersprint", "specialty_rof", "specialty_flakjacket", "specialty_deadshot" );
    level._st_perk_setups[ "zombie_moon" ] =            array( "specialty_armorvest", "specialty_fastreload", "specialty_longersprint", "specialty_flakjacket" );
    
    level._st_perk_setups[ "zombie_cod5_prototype" ] =  array( "specialty_additionalprimaryweapon" );
    level._st_perk_setups[ "zombie_cod5_asylum" ] =     array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload", "specialty_rof" );
    level._st_perk_setups[ "zombie_cod5_sumpf" ] =      array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload" );
    level._st_perk_setups[ "zombie_cod5_factory" ] =    array( "specialty_quickrevive", "specialty_armorvest", "specialty_fastreload", "specialty_additionalprimaryweapon" );
}

give_perks()
{
    perks = get_selected_perks();

    if ( perks.size == 0 )
    {
        return;
    }

    for ( i = 0; i < perks.size; i++ )
    {
        // mule can be turned off
        if ( !IsDefined( level.zombie_additionalprimaryweapon_machine_origin ) && perks[i] == "specialty_additionalprimaryweapon" )
        {
            continue;
        }

        // needed so that the sprint meter resizes correctly
        if ( perks[i] == "specialty_longersprint" )
        {
            self SetClientDvar( "st_has_longersprint", "1" );
        }

        self [[ getFunction( "maps/_zombiemode_perks", "give_perk" ) ]]( perks[i], true );
    }

    if ( !IsDefined( self._st_retaining_perks ) )
    {
        self thread player_retain_perks();
    }
}

player_retain_perks()
{
    self endon( "disconnect" );
    self._st_retaining_perks = 1;

    for ( ;; )
    {
        self waittill( "player_revived" );

        if ( GetDvar( "st_retain_perks" ) == "1" )
        {
            self thread give_perks();
        }
    }
}

get_selected_perks()
{
    perks = [];
    option = GetDvar( "st_perk_setup" );

    if ( option == "all" )
    {
        vending_triggers = GetEntArray( "zombie_vending", "targetname" );

        for ( i = 0; i < vending_triggers.size; i++ )
        {
            perks[ perks.size ] = vending_triggers[i].script_noteworthy;
        }

        return perks;
    }
    else if ( option == "setup" )
    {
        if ( !IsDefined( level._st_perk_setups[ level.script ] ) )
        {
            return [];
        }

        return level._st_perk_setups[ level.script ];
    }

    return [];
}