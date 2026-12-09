#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_coast()
{
    tactical = "zombie_nesting_dolls";

    register_solo_preset( "highround",      "humangun_upgraded_zm",                "crossbow_explosive_upgraded_zm",   "sniper_explosive_upgraded_zm",     tactical );
    register_solo_preset( "nobleeds",       "crossbow_explosive_upgraded_zm",      "ray_gun_upgraded_zm",              "sniper_explosive_upgraded_zm",     tactical );
    register_solo_preset( "speedrun",       "m1911_upgraded_zm",                   "sniper_explosive_upgraded_zm",     "ray_gun_upgraded_zm",              tactical );
    register_solo_preset( "nopower",        "sniper_explosive_zm",                 "ray_gun_zm",                       "m72_law_zm",                       tactical );

    register_coop_preset( "highround",  0,  "crossbow_explosive_upgraded_zm",      "sniper_explosive_upgraded_zm",     "mp5_upgraded_zm",                  tactical );
    register_coop_preset( "highround",  1,  "humangun_upgraded_zm",                "ray_gun_upgraded_zm",              "mp5_upgraded_zm",                  undefined );
    register_coop_preset( "highround",  2,  "knife_ballistic_upgraded_zm",         "ray_gun_upgraded_zm",              "mp5_upgraded_zm",                  undefined );
    register_coop_preset( "highround",  3,  "cz75dw_upgraded_zm",                  "ray_gun_upgraded_zm",              "mp5_upgraded_zm",                  undefined );

    register_coop_preset( "speedrun",   0,  "m1911_upgraded_zm",                   "sniper_explosive_upgraded_zm",     "ray_gun_upgraded_zm",              tactical );
    register_coop_preset( "speedrun",   1,  "m1911_upgraded_zm",                   "humangun_upgraded_zm",             "ray_gun_upgraded_zm",              undefined );
    register_coop_preset( "speedrun",   2,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",              "hk21_upgraded_zm",                 undefined );
    register_coop_preset( "speedrun",   3,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",              "hk21_upgraded_zm",                 undefined );

    register_coop_preset( "nopower",    0,  "sniper_explosive_zm",                 "ray_gun_zm",                       "m72_law_zm",                       tactical );
    register_coop_preset( "nopower",    1,  "ray_gun_zm",                          "m72_law_zm",                       "ak74u_zm",                         undefined );
    register_coop_preset( "nopower",    2,  "ray_gun_zm",                          "m72_law_zm",                       "ak74u_zm",                         undefined );
    register_coop_preset( "nopower",    3,  "ray_gun_zm",                          "m72_law_zm",                       "ak74u_zm",                         undefined );

    register_coop_preset( "boat",       0,  "humangun_upgraded_zm",                "ray_gun_upgraded_zm",              "m16_gl_upgraded_zm",               tactical );
    register_coop_preset( "boat",       1,  "m16_gl_upgraded_zm",                  "crossbow_explosive_upgraded_zm",   "ray_gun_upgraded_zm",              undefined );
    register_coop_preset( "boat",       2,  "sniper_explosive_upgraded_zm",        "ray_gun_upgraded_zm",              "m16_gl_upgraded_zm",               undefined );
    register_coop_preset( "boat",       3,  "knife_ballistic_upgraded_zm",         "ray_gun_upgraded_zm",              "m16_gl_upgraded_zm",               undefined );

    register_mine_trigger( "claymore_purchase" );
}