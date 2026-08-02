#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_pentagon()
{
    tacticle = "zombie_cymbal_monkey";

    register_solo_preset( "highround",       "crossbow_explosive_upgraded_zm",      "ray_gun_upgraded_zm",                  "",                     tacticle );
    register_solo_preset( "speedrun",        "crossbow_explosive_upgraded_zm",      "ray_gun_upgraded_zm",                  "m1911_upgraded_zm",    tacticle );
    register_solo_preset( "nopower",         "freezegun_zm",                        "ray_gun_zm",                           "",                     tacticle );
    register_solo_preset( "instas",          "crossbow_explosive_upgraded_zm",      "ithaca_zm",                            "",                     tacticle );

    register_coop_preset( "highround",   0,  "crossbow_explosive_upgraded_zm",      "ray_gun_upgraded_zm",                  "mpl_zm",               tacticle );
    register_coop_preset( "highround",   1,  "knife_ballistic_upgraded_zm",         "ray_gun_upgraded_zm",                  "mpl_zm",               tacticle );
    register_coop_preset( "highround",   2,  "freezegun_upgraded_zm",               "ray_gun_upgraded_zm",                  "mpl_zm",               tacticle );
    register_coop_preset( "highround",   3,  "ray_gun_upgraded_zm",                 "mpl_zm",                               "",                     tacticle );

    register_coop_preset( "speedrun",    0,  "crossbow_explosive_upgraded_zm",      "ray_gun_upgraded_zm",                  "m1911_upgraded_zm",    tacticle );
    register_coop_preset( "speedrun",    1,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",                  "m16_gl_upgraded_zm",   tacticle );
    register_coop_preset( "speedrun",    2,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",                  "m16_gl_upgraded_zm",   tacticle );
    register_coop_preset( "speedrun",    3,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",                  "m16_gl_upgraded_zm",   tacticle );

    register_coop_preset( "nopower",     0,  "freezegun_zm",                        "ray_gun_zm",                           "",                     tacticle );
    register_coop_preset( "nopower",     1,  "ray_gun_zm",                          "m72_law_zm",                           "",                     tacticle );
    register_coop_preset( "nopower",     2,  "ray_gun_zm",                          "m72_law_zm",                           "",                     tacticle );
    register_coop_preset( "nopower",     3,  "ray_gun_zm",                          "m72_law_zm",                           "",                     tacticle );

    register_coop_preset( "instas",      0,  "crossbow_explosive_upgraded_zm",      "ithaca_upgraded_zm",                   "",                     tacticle );
    register_coop_preset( "instas",      1,  "knife_ballistic_upgraded_zm",         "ithaca_upgraded_zm",                   "",                     tacticle );
    register_coop_preset( "instas",      2,  "ithaca_upgraded_zm",                  "mpl_zm",                               "",                     tacticle );
    register_coop_preset( "instas",      3,  "ithaca_upgraded_zm",                  "mpl_zm",                               "",                     tacticle );

    register_melee_weapon( "bowie_knife_zm" );
    register_mine_trigger( "claymore_purchase" );
}