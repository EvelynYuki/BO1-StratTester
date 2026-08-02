#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_cod5_asylum()
{
    tacticle = "zombie_cymbal_monkey";

    register_solo_preset( "nopower",         "freezegun_zm",     "ray_gun_zm",         "nonexistinggun",   tacticle );
    register_solo_preset( "speedrun",        "hk21_zm",          "ray_gun_zm",         "nonexistinggun",   tacticle );
    register_solo_preset( "highround",       "cz75dw_zm",        "zombie_thompson",    "nonexistinggun",   tacticle );

    register_coop_preset( "highround",   0,  "cz75dw_zm",        "zombie_thompson",    "",   tacticle );
    register_coop_preset( "highround",   1,  "cz75dw_zm",        "zombie_thompson",    "",   tacticle );
    register_coop_preset( "highround",   2,  "cz75dw_zm",        "zombie_thompson",    "",   tacticle );
    register_coop_preset( "highround",   3,  "cz75dw_zm",        "zombie_thompson",    "",   tacticle );

    register_coop_preset( "speedrun",    0,  "freezegun_zm",     "ray_gun_zm",         "",   tacticle );
    register_coop_preset( "speedrun",    1,  "hk21_zm",          "ray_gun_zm",         "",   tacticle );
    register_coop_preset( "speedrun",    2,  "hk21_zm",          "ray_gun_zm",         "",   tacticle );
    register_coop_preset( "speedrun",    3,  "hk21_zm",          "ray_gun_zm",         "",   tacticle );

    register_coop_preset( "nopower",     0,  "freezegun_zm",     "ray_gun_zm",         "",   tacticle );
    register_coop_preset( "nopower",     1,  "hk21_zm",          "ray_gun_zm",         "",   tacticle );
    register_coop_preset( "nopower",     2,  "hk21_zm",          "ray_gun_zm",         "",   tacticle );
    register_coop_preset( "nopower",     3,  "hk21_zm",          "ray_gun_zm",         "",   tacticle );

    register_mine_trigger( "betty_purchase" );
}