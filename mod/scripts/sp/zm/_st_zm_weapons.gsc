#include maps\_utility;
#include common_scripts\utility;

// have to include these so that they load
#include scripts\sp\zm\presets\_st_preset_zombie_theater;
#include scripts\sp\zm\presets\_st_preset_zombie_pentagon;
#include scripts\sp\zm\presets\_st_preset_zombie_cosmodrome;
#include scripts\sp\zm\presets\_st_preset_zombie_coast;
#include scripts\sp\zm\presets\_st_preset_zombie_temple;
#include scripts\sp\zm\presets\_st_preset_zombie_moon;
#include scripts\sp\zm\presets\_st_preset_zombie_cod5_prototype;
#include scripts\sp\zm\presets\_st_preset_zombie_cod5_asylum;
#include scripts\sp\zm\presets\_st_preset_zombie_cod5_sumpf;
#include scripts\sp\zm\presets\_st_preset_zombie_cod5_factory;

init_weapon_presets()
{
    level._st_weapon_presets = [];
    level._st_melee_weapon = undefined;
    level._st_mine_trigger = undefined;

    register_presets();
}

register_presets()
{
    preset_func = getFunction( "scripts/sp/zm/presets/_st_preset_" + level.script, "preset_" + level.script );

    if ( IsDefined( preset_func ) )
    {
        [[ preset_func ]]();
    }
}

register_solo_preset( preset_name, wpn1, wpn2, wpn3, tactical )
{
    register_weapon_preset( "solo", preset_name, 0, wpn1, wpn2, wpn3, tactical );
}

register_coop_preset( preset_name, index, wpn1, wpn2, wpn3, tactical )
{
    register_weapon_preset( "coop", preset_name, index, wpn1, wpn2, wpn3, tactical );
}

register_weapon_preset( mode, preset_name, index, wpn1, wpn2, wpn3, tactical )
{
    level._st_weapon_presets[ mode ][ preset_name ][ index ] = build_weapon_preset( wpn1, wpn2, wpn3, tactical );
}

build_weapon_preset( wpn1, wpn2, wpn3, tactical )
{
    weapons = [];

    if ( IsDefined( wpn1 ) && wpn1 != "" )
    {
        weapons[ weapons.size ] = wpn1;
    }

    if ( IsDefined( wpn2 ) && wpn2 != "" )
    {
        weapons[ weapons.size ] = wpn2;
    }
        
    if ( IsDefined( wpn3 ) && wpn3 != "" )
    {
        weapons[ weapons.size ] = wpn3;
    }

    if ( !IsDefined( tactical ) )
    {
        tactical = "";
    }

    preset = SpawnStruct();
    preset.weapons = weapons;
    preset.tactical = tactical;
    
    return preset;
}

register_melee_weapon( weapon )
{
    level._st_melee_weapon = weapon;
}

register_mine_trigger( targetname )
{
    level._st_mine_trigger = targetname;
}

get_player_mode()
{
    if ( GetPlayers().size > 1 )
    {
        return "coop";
    }

    return "solo";
}

get_weapon_preset( mode, index )
{
    preset_name = GetDvar( "st_weapon_preset" );

    if ( preset_name == "" || !IsDefined( level._st_weapon_presets[ mode ][ preset_name ] ) )
    {
        preset_name = "highround";
    }

    // COTD no bleeds doesn't exist in coop
    if ( get_player_mode() == "coop" && preset_name == "nobleeds" )
    {
        preset_name = "highround";
    }

    return level._st_weapon_presets[ mode ][ preset_name ][ index ];
}

give_weapon_preset()
{
    level waittill( "fade_introblack" );

    mode  = get_player_mode();
    index = self GetEntityNumber();
    preset = get_weapon_preset( mode, index );

    if ( !IsDefined( preset ) )
    {
        return;
    }

    if ( GetDvar( "st_give_weapons" ) == "1" )
    {
        self apply_weapons( index, preset );
    }

    if ( GetDvar( "st_give_melee" ) == "1" )
    {
        self give_melee_weapon();
    }

    if ( GetDvar( "st_give_mines" ) == "1" )
    {
        self give_mines();
    }

    if ( GetDvar( "st_give_tacticals" ) == "1" )
    {
        self thread give_tactical( get_player_tactical( index, preset ) );
    }
}

apply_weapons( index, preset )
{
    self TakeWeapon( "m1911_zm" );

    weapons = get_player_weapons( index, preset );

    for ( i = 0; i < weapons.size; i++ )
    {
        if ( i == 2 && !self HasPerk( "specialty_additionalprimaryweapon" ) )
        {
            continue;
        }

        self give_weapon( weapons[i] );
    }

    if ( weapons.size > 0 )
    {
        self SwitchToWeapon( weapons[0] );
    }

    if ( level.script == "zombie_moon" )
    {
        self give_hacker();
    }
}

get_player_weapons( index, preset )
{
    weapons = [];

    for ( slot = 0; slot < 3; slot++ )
    {
        weapon = get_weapon_override( index, slot );

        if ( !IsDefined( weapon ) && slot < preset.weapons.size )
        {
            weapon = preset.weapons[ slot ];
        }

        if ( IsDefined( weapon ) && weapon != "" )
        {
            weapons[ weapons.size ] = weapon;
        }
    }

    return weapons;
}

get_weapon_override( index, slot )
{
    if ( GetDvar( "st_use_cfg_weapons" ) == "1" )
    {
        return undefined;
    }

    dvar_name = "st_" + index + "_wpn" + ( slot + 1 );
    weapon = GetDvar( dvar_name );

    if ( weapon == "" )
    {
        return undefined;
    }

    if ( !is_weapon_valid_for_map( weapon ) )
    {
        return undefined;
    }

    return weapon;
}

get_player_tactical( index, preset )
{
    tactical = GetDvar( "st_" + index + "_tact" );

    if ( tactical != "" )
    {
        return tactical;
    }

    return preset.tactical;
}

is_weapon_valid_for_map( weapon )
{
    if ( IsDefined( level.zombie_weapons[ weapon ] ) )
    {
        return true;
    }

    return [[ getFunction( "maps/_zombiemode_weapons", "is_weapon_upgraded" ) ]]( weapon );
}

give_weapon( weapon )
{
    if ( !IsDefined( level.zombie_weapons[ weapon ] ) && ![[ getFunction( "maps/_zombiemode_weapons", "is_weapon_upgraded" ) ]]( weapon ) )
    {
        return;
    }

    // gives pap weapons their camo
    if ( IsSubStr( weapon, "upgraded" ) )
    {
        self GiveWeapon( weapon, 0, self [[ getFunction( "maps/_zombiemode_weapons", "get_pack_a_punch_weapon_options" ) ]]( weapon ) );
    }
    else
    {
        self GiveWeapon( weapon );
    }

    // grenade launchers need their own ammo given
    if ( weapon == "microwavegundw_upgraded_zm" )
    {
        self GiveMaxAmmo( "microwavegun_upgraded_zm" );
    }
    else if ( weapon == "microwavegundw_zm" )
    {
        self GiveMaxAmmo( "microwavegun_zm" );
    }
    else if ( weapon == "m16_gl_upgraded_zm" )
    {
        self GiveMaxAmmo( "gl_m16_upgraded_zm" );
    }

    self GiveMaxAmmo( weapon );
}

give_melee_weapon()
{
    weapon = level._st_melee_weapon;

    if ( IsDefined( weapon ) )
    {
        self GiveWeapon( weapon );
    }
}

give_mines()
{
    targetname = level._st_mine_trigger;

    if ( !IsDefined( targetname ) )
    {
        return;
    }

    trigs = GetEntArray( targetname, "targetname" );

    if ( trigs.size > 0 )
    {
        trigs[0] notify( "trigger", self );
    }
}

give_tactical( tactical )
{
    level endon( "end_game" );
    self endon( "disconnect" );

    level waittill( "start_of_round" );

    func = get_tactical_func( tactical );
    if ( IsDefined( func ) )
    {
        self [[ func ]]();
    }
}

get_tactical_func( tactical )
{
    switch ( tactical )
    {
        case "zombie_black_hole_bomb":
            return getFunction( "maps/_zombiemode_weap_black_hole_bomb", "player_give_black_hole_bomb" );

        case "zombie_nesting_dolls":
            return getFunction( "maps/_zombiemode_weap_nesting_dolls", "player_give_nesting_dolls" );

        case "zombie_quantum_bomb":
            return getFunction( "maps/_zombiemode_weap_quantum_bomb", "player_give_quantum_bomb" );

        default:
            return getFunction( "maps/_zombiemode_weap_cymbal_monkey", "player_give_cymbal_monkey" );
    }
}

give_hacker()
{
    hacker_triggers = GetEntArray( "zombie_equipment_upgrade", "targetname" ); 

    for ( i = 0; i < hacker_triggers.size; i++ ) 
    { 
        if ( IsDefined( hacker_triggers[i].zombie_equipment_upgrade ) && hacker_triggers[i].zombie_equipment_upgrade == "equip_hacker_zm" )
        {
            hacker_triggers[i] notify( "trigger", self ); 
        }
    }
}