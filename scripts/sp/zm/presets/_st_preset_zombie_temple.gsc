#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_temple()
{
    tacticle = "zombie_cymbal_monkey";

    register_solo_preset( "highround",       "shrink_ray_upgraded_zm",              "crossbow_explosive_upgraded_zm",       "m16_gl_upgraded_zm",               tacticle );
    register_solo_preset( "speedrun",        "m1911_upgraded_zm",                   "shrink_ray_upgraded_zm",               "ray_gun_upgraded_zm",              tacticle );
    register_solo_preset( "nopower",         "shrink_ray_zm",                       "ray_gun_zm",                           "",                                 tacticle );

    register_coop_preset( "highround",   0,  "shrink_ray_upgraded_zm",              "ray_gun_upgraded_zm",                  "m16_gl_upgraded_zm",               tacticle );
    register_coop_preset( "highround",   1,  "crossbow_explosive_upgraded_zm",      "ray_gun_upgraded_zm",                  "m16_gl_upgraded_zm",               tacticle );
    register_coop_preset( "highround",   2,  "knife_ballistic_upgraded_zm",         "ray_gun_upgraded_zm",                  "m16_gl_upgraded_zm",               tacticle );
    register_coop_preset( "highround",   3,  "m16_gl_upgraded_zm",                  "ray_gun_upgraded_zm",                  "",                                 tacticle );

    register_coop_preset( "speedrun",    0,  "m1911_upgraded_zm",                   "shrink_ray_upgraded_zm",               "ray_gun_upgraded_zm",              tacticle );
    register_coop_preset( "speedrun",    1,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",                  "crossbow_explosive_upgraded_zm",   tacticle );
    register_coop_preset( "speedrun",    2,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",                  "hk21_upgraded_zm",                 tacticle );
    register_coop_preset( "speedrun",    3,  "m1911_upgraded_zm",                   "ray_gun_upgraded_zm",                  "hk21_upgraded_zm",                 tacticle );

    register_coop_preset( "nopower",     0,  "shrink_ray_zm",                       "ray_gun_zm",                           "",                                 tacticle );
    register_coop_preset( "nopower",     1,  "knife_ballistic_zm",                  "crossbow_explosive_zm",                "",                                 tacticle );
    register_coop_preset( "nopower",     2,  "cz75dw_zm",                           "ak74u_zm",                             "",                                 tacticle );
    register_coop_preset( "nopower",     3,  "cz75dw_zm",                           "ak74u_zm",                             "",                                 tacticle );

    register_melee_weapon( "bowie_knife_zm" );
    register_mine_trigger( "spikemore_purchase" );
}