#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_cosmodrome()
{
    tactical = "zombie_black_hole_bomb";

    register_solo_preset( "highround",       "thundergun_upgraded_zm",              "crossbow_explosive_upgraded_zm",   "hk21_zm",                          tactical );
    register_solo_preset( "speedrun",        "m1911_upgraded_zm",                   "thundergun_upgraded_zm",           "ray_gun_upgraded_zm",              tactical );
    register_solo_preset( "nopower",         "thundergun_zm",                       "ray_gun_zm",                       "",                                 tactical );
    register_solo_preset( "instas",          "thundergun_upgraded_zm",              "crossbow_explosive_upgraded_zm",   "m16_gl_upgraded_zm",               tactical );

    register_coop_preset( "highround",   0,  "thundergun_upgraded_zm",              "hk21_zm",                          "cz75dw_upgraded_zm",               tactical );
    register_coop_preset( "highround",   1,  "crossbow_explosive_upgraded_zm",      "cz75dw_upgraded_zm",               "",                                 tactical );
    register_coop_preset( "highround",   2,  "knife_ballistic_upgraded_zm",         "hk21_zm",                          "",                                 tactical );
    register_coop_preset( "highround",   3,  "cz75dw_upgraded_zm",                  "hk21_zm",                          "",                                 tactical );

    register_coop_preset( "speedrun",    0,  "m1911_upgraded_zm",                   "thundergun_upgraded_zm",           "ray_gun_upgraded_zm",              tactical );
    register_coop_preset( "speedrun",    1,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",              "crossbow_explosive_upgraded_zm",   tactical );
    register_coop_preset( "speedrun",    2,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",              "hk21_upgraded_zm",                 tactical );
    register_coop_preset( "speedrun",    3,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",              "hk21_upgraded_zm",                 tactical );

    register_coop_preset( "nopower",     0,  "thundergun_zm",                       "knife_ballistic_zm",               "",                                 tactical );
    register_coop_preset( "nopower",     1,  "cz75dw_zm",                           "crossbow_explosive_zm",            "",                                 tactical );
    register_coop_preset( "nopower",     2,  "cz75dw_zm",                           "mp5k_zm",                          "",                                 tactical );
    register_coop_preset( "nopower",     3,  "cz75dw_zm",                           "mp5k_zm",                          "",                                 tactical );

    register_coop_preset( "instas",      0,  "thundergun_upgraded_zm",              "m16_gl_upgraded_zm",               "",                                 tactical );
    register_coop_preset( "instas",      1,  "crossbow_explosive_upgraded_zm",      "m16_gl_upgraded_zm",               "",                                 tactical );
    register_coop_preset( "instas",      2,  "knife_ballistic_upgraded_zm",         "m16_gl_upgraded_zm",               "",                                 tactical );
    register_coop_preset( "instas",      3,  "cz75dw_upgraded_zm",                  "m16_gl_upgraded_zm",               "",                                 tactical );

    register_mine_trigger( "claymore_purchase" );
}