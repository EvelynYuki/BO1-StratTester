#include maps\_utility;
#include common_scripts\utility;
#include maps\_zombiemode_utility;

// every map has a power switch, but some need some additional setup
// such as ascension with opening pack a punch.
init_power_setups()
{
    level._st_power_setups = [];
    level._st_power_setups[ "zombie_pentagon" ] = ::pentagon_power_on;
    level._st_power_setups[ "zombie_cosmodrome" ] = ::cosmodrome_power_on;
    level._st_power_setups[ "zombie_temple" ] = ::temple_power_on;
    level._st_power_setups[ "zombie_moon" ] = ::moon_power_on;
    level._st_power_setups[ "zombie_cod5_asylum" ] = ::asylum_power_on;
    level._st_power_setups[ "zombie_cod5_sumpf" ] = ::sumpf_power_on;
    level._st_power_setups[ "zombie_cod5_factory" ] = ::factory_power_on;
}

turn_on_power()
{
    level waittill( "fade_introblack" );

    if ( GetDvar( "st_turn_power_on" ) == "0" )
    {
        return;
    }

    // some maps have specific setup
    if ( IsDefined( level._st_power_setups[ level.script ] ) )
    {
        level thread [[ level._st_power_setups[ level.script ] ]]();
        return;
    }

    // default to this
    hit_power_switch();
}

hit_power_switch()
{
    trig = GetEnt( "use_elec_switch", "targetname" );
    trig notify( "trigger" );
}

pentagon_power_on()
{
    hit_power_switch();
    flag_set( "power_on" );
}

cosmodrome_power_on()
{
    hit_power_switch();
    flag_set( "power_on" );
    [[ getFunction( "maps/zombie_cosmodrome_pack_a_punch", "pack_a_punch_open_door" ) ]]();
}

temple_power_on()
{
    flag_set( "left_switch_done" );
    flag_set( "right_switch_done" );
}

moon_power_on()
{
    flag_wait( "teleporter_used" );
    wait_network_frame();
    hit_power_switch();
}

asylum_power_on()
{
    trig = GetEnt( "use_master_switch", "targetname" );
    trig notify( "trigger" );
}

sumpf_power_on()
{
    // do nothing, zipline = bad for the main strat
}

factory_power_on()
{
    trig = getent( "use_power_switch", "targetname" );
    trig notify( "trigger" );

    wait 0.5;

    trigger = GetEnt( "trigger_teleport_core", "targetname" );
    for ( i = 0; i < 3; i++ )
    {
        while ( level.is_cooldown )
        {
            wait 0.05;
        }

        level.teleporter_pad_trig[i] notify( "trigger" );
        wait 0.05;
        trigger notify( "trigger" );
    }
}