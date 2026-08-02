#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_cod5_factory()
{
    tacticle = "zombie_cymbal_monkey";

    register_solo_preset( "highround",       "tesla_gun_upgraded_zm",         "ray_gun_upgraded_zm",        "zombie_thompson",       tacticle );
    register_solo_preset( "speedrun",        "m1911_upgraded_zm",             "tesla_gun_upgraded_zm",      "ray_gun_upgraded_zm",   tacticle );
    register_solo_preset( "nopower",         "tesla_gun_zm",                  "ray_gun_zm",                 "",                      tacticle );
    register_solo_preset( "instas",          "tesla_gun_upgraded_zm",         "zombie_thompson_upgraded",   "ray_gun_upgraded_zm",   tacticle );

    register_coop_preset( "highround",   0,  "tesla_gun_upgraded_zm",         "ray_gun_upgraded_zm",             "zombie_thompson",   tacticle );
    register_coop_preset( "highround",   1,  "ray_gun_upgraded_zm",           "crossbow_explosive_upgraded_zm",  "zombie_thompson",   tacticle );
    register_coop_preset( "highround",   2,  "ray_gun_upgraded_zm",           "knife_ballistic_upgraded_zm",     "zombie_thompson",   tacticle );
    register_coop_preset( "highround",   3,  "ray_gun_upgraded_zm",           "zombie_thompson",                 "",                  tacticle );

    register_coop_preset( "speedrun",    0,  "m1911_upgraded_zm",             "tesla_gun_upgraded_zm",   "ray_gun_upgraded_zm",   tacticle );
    register_coop_preset( "speedrun",    1,  "m1911_upgraded_zm",             "ray_gun_upgraded_zm",     "hk21_upgraded_zm",      tacticle );
    register_coop_preset( "speedrun",    2,  "m1911_upgraded_zm",             "ray_gun_upgraded_zm",     "hk21_upgraded_zm",      tacticle );
    register_coop_preset( "speedrun",    3,  "m1911_upgraded_zm",             "ray_gun_upgraded_zm",     "hk21_upgraded_zm",      tacticle );

    register_coop_preset( "nopower",     0,  "tesla_gun_zm",                  "ray_gun_zm",   "",   tacticle );
    register_coop_preset( "nopower",     1,  "ray_gun_zm",                    "hk21_zm",      "",   tacticle );
    register_coop_preset( "nopower",     2,  "ray_gun_zm",                    "hk21_zm",      "",   tacticle );
    register_coop_preset( "nopower",     3,  "ray_gun_zm",                    "hk21_zm",      "",   tacticle );

    register_coop_preset( "instas",      0,  "tesla_gun_upgraded_zm",         "zombie_thompson_upgraded",   "ray_gun_upgraded_zm",   tacticle );
    register_coop_preset( "instas",      1,  "ray_gun_upgraded_zm",           "zombie_thompson_upgraded",   "",                      tacticle );
    register_coop_preset( "instas",      2,  "ray_gun_upgraded_zm",           "zombie_thompson_upgraded",   "",                      tacticle );
    register_coop_preset( "instas",      3,  "ray_gun_upgraded_zm",           "zombie_thompson_upgraded",   "",                      tacticle );

    register_melee_weapon( "bowie_knife_zm" );
    register_mine_trigger( "betty_purchase" );
}