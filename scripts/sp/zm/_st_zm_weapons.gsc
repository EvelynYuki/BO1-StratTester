#include maps\_utility;
#include common_scripts\utility;

// have to include these so that they load
#include scripts\sp\zm\presets\_st_preset_zombie_theater;

init_weapon_presets()
{
    level._st_weapon_presets = [];
    level._st_melee_weapon  = [];
    level._st_mine_trigger  = [];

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

register_solo_preset( preset_name, index, wpn1, wpn2, wpn3, tactical_id )
{
    register_weapon_preset( "solo", preset_name, index, wpn1, wpn2, wpn3, tactical_id );
}

register_coop_preset( preset_name, index, wpn1, wpn2, wpn3, tactical_id )
{
    register_weapon_preset( "coop", preset_name, index, wpn1, wpn2, wpn3, tactical_id );
}

register_weapon_preset( mode, preset_name, index, wpn1, wpn2, wpn3, tactical_id )
{
    level._st_weapon_presets[ mode ][ preset_name ][ index ] = build_weapon_preset( wpn1, wpn2, wpn3, tactical_id );
}

build_weapon_preset( wpn1, wpn2, wpn3, tactical_id )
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

    if ( !IsDefined( tactical_id ) )
    {
        tactical_id = "";
    }

    preset = SpawnStruct();
    preset.weapons = weapons;
    preset.tactical_id = tactical_id;
    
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
        self TakeWeapon( "m1911_zm" );

        for ( i = 0; i < preset.weapons.size; i++ )
        {
            if ( i == 2 && !self HasPerk( "specialty_additionalprimaryweapon" ) )
            {
                continue;
            }

            self give_weapon( preset.weapons[i] );
        }

        if ( preset.weapons.size > 0 )
        {
            self SwitchToWeapon( preset.weapons[0] );
        }
    }

    if ( GetDvar( "st_award_melee" ) == "1" )
    {
        self award_melee_weapon();
    }

    if ( GetDvar( "st_award_mines" ) == "1" )
    {
        self award_mines();
    }

    if ( GetDvar( "st_award_tacticals" ) == "1" )
    {
        self thread give_tactical( preset.tactical_id );
    }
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

award_melee_weapon()
{
    weapon = level._st_melee_weapon;

    if ( IsDefined( weapon ) )
    {
        self GiveWeapon( weapon );
    }
}

award_mines()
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

give_tactical( tactical_id )
{
    level endon( "end_game" );
    self endon( "disconnect" );

    level waittill( "start_of_round" );

    func = get_tacticle_func( tactical_id );
    if ( IsDefined( func ) )
    {
        self [[ func ]]();
    }
}

get_tacticle_func( tactical_id )
{
    switch ( tactical_id )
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
