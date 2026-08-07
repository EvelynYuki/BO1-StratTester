#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_theater()
{
    tactical = "zombie_cymbal_monkey";

    register_solo_preset( "highround",   0,  "thundergun_zm",                    "mpl_zm",                           "",                     tactical );
    register_solo_preset( "speedrun",    0,  "thundergun_upgraded_zm",           "ray_gun_upgraded_zm",              "m1911_upgraded_zm",    tactical );
    register_solo_preset( "nopower",     0,  "thundergun_zm",                    "ray_gun_zm",                       "",                     tactical );
    register_solo_preset( "novas",       0,  "thundergun_upgraded_zm",           "crossbow_explosive_upgraded_zm",   "cz75dw_upgraded_zm",   tactical );

    register_coop_preset( "highround",   0,  "thundergun_zm",                    "mpl_zm",                           "ray_gun_zm",           tactical );
    register_coop_preset( "highround",   1,  "ray_gun_zm",                       "mpl_zm",                           "",                     tactical );
    register_coop_preset( "highround",   2,  "ray_gun_zm",                       "mpl_zm",                           "",                     tactical );
    register_coop_preset( "highround",   3,  "ray_gun_zm",                       "mpl_zm",                           "",                     tactical );

    register_coop_preset( "speedrun",    0,  "thundergun_upgraded_zm",           "ray_gun_upgraded_zm",              "mp40_zm",              tactical );
    register_coop_preset( "speedrun",    1,  "m1911_upgraded_zm",                "ray_gun_upgraded_zm",              "hk21_upgraded_zm",     tactical );
    register_coop_preset( "speedrun",    2,  "m1911_upgraded_zm",                "ray_gun_upgraded_zm",              "hk21_upgraded_zm",     tactical );
    register_coop_preset( "speedrun",    3,  "m1911_upgraded_zm",                "ray_gun_upgraded_zm",              "hk21_upgraded_zm",     tactical );

    register_coop_preset( "nopower",     0,  "thundergun_zm",                    "ray_gun_zm",                       "",                     tactical );
    register_coop_preset( "nopower",     1,  "ray_gun_zm",                       "m72_law_zm",                       "",                     tactical );
    register_coop_preset( "nopower",     2,  "ray_gun_zm",                       "m72_law_zm",                       "",                     tactical );
    register_coop_preset( "nopower",     3,  "ray_gun_zm",                       "m72_law_zm",                       "",                     tactical );

    register_coop_preset( "novas",       0,  "thundergun_upgraded_zm",           "crossbow_explosive_upgraded_zm",   "cz75dw_upgraded_zm",   tactical );
    register_coop_preset( "novas",       1,  "crossbow_explosive_upgraded_zm",   "ray_gun_upgraded_zm",              "cz75dw_upgraded_zm",   tactical );
    register_coop_preset( "novas",       2,  "knife_ballistic_upgraded_zm",      "ray_gun_upgraded_zm",              "cz75dw_upgraded_zm",   tactical );
    register_coop_preset( "novas",       3,  "ray_gun_upgraded_zm",              "cz75dw_upgraded_zm",               "",                     tactical );

    register_melee_weapon( "bowie_knife_zm" );
    register_mine_trigger( "claymore_purchase" );
}