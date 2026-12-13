give_equipment()
{
    // equipment
    self.lives = GetDvarInt( "st_zt_lives" );
    self.bombs = GetDvarInt( "st_zt_nukes" );
    self.boosters = GetDvarInt( "st_zt_boosts" );

    num = self GetEntityNumber();

    fate = GetDvar( "st_zt_fate_" + num );
    if ( fate == "none" )
    {
        return;
    }

    self.fate = fate;
    level.fates_have_been_chosen = true;

    switch ( fate )
    {
        case "furious_feet":
            level thread [[ getFunction( "maps/_zombietron_fate", "directed_fate_to" ) ]]( self, "zombietron_lightning_bolt", 1.75, getFunction( "maps/_zombietron_fate", "furious_feet_fate" ) );
            wait 1;
            level [[ getFunction( "maps/_zombietron_fate", "directed_fate_to" ) ]]( self, "p_rus_boots", 4, getFunction( "maps/_zombietron_fate", "furious_feet_fate" ) );
            break;

        case "firepower":
            level thread [[ getFunction( "maps/_zombietron_fate", "directed_fate_to" ) ]]( self, GetWeaponModel( "minigun_zt", 0 ), 2, getFunction( "maps/_zombietron_fate", "firepower_fate" ) );
            break;

        case "fortune":
            level thread [[ getFunction( "maps/_zombietron_fate", "directed_fate_to" ) ]]( self, "zombietron_ruby", 5, getFunction( "maps/_zombietron_fate", "fortune_fate" ) );
            break;

        case "friendship":
            level [[ getFunction( "maps/_zombietron_fate", "directed_fate_to" ) ]]( self, "fxanim_zombies_crow_mod", 4, getFunction( "maps/_zombietron_fate", "friendship_fate" ) );
            break;
    }
}

set_minibosses()
{
    // prison break
    if ( level.round_number > 9 )
    {
        level.RandomMiniBosses[level.RandomMiniBosses.size] = [[ getFunction( "maps/_zombietron_challenges", "get_challenge_by_type" ) ]]( "sergei" ).spawner;
    }

    // creepy crawlers
    if ( level.round_number > 13 )
    {
        level.RandomMiniBosses[level.RandomMiniBosses.size] = [[ getFunction( "maps/_zombietron_challenges", "get_challenge_by_type" ) ]]( "quad" ).spawner;
    }

    // down pour
    if ( level.round_number > 22 )
    {
        level.RandomMiniBosses[level.RandomMiniBosses.size] = [[ getFunction( "maps/_zombietron_challenges", "get_challenge_by_type" ) ]]( "engineer" ).spawner;
    }

    // dogs
    if ( level.round_number > 34 )
    {
        level.RandomMiniBosses[level.RandomMiniBosses.size] = [[ getFunction( "maps/_zombietron_challenges", "get_challenge_by_type" ) ]]( "dog" ).spawner;
    }
}

set_round()
{
    level.round_number = GetDvarInt( "st_zt_round_number" );

    // make sure the arena, move speed and health are correct
    for ( i = 1; i < level.round_number; i++ )
    {
        level.zombie_move_speed	+= level.zombie_vars["zombie_speed_inc"]; 
        level.zombie_health	+= level.zombie_vars["zombie_health_inc"];
        [[ getFunction( "maps/_zombietron_main", "update_next_arena" ) ]]();
    }
}