#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_moon()
{
    tacticle = "zombie_black_hole_bomb";

    register_solo_preset( "highround",       "microwavegundw_upgraded_zm",   "m16_gl_upgraded_zm",      "",                        tacticle );
    register_solo_preset( "speedrun",        "microwavegundw_upgraded_zm",   "m1911_upgraded_zm",       "",                        tacticle );

    register_coop_preset( "highround",   0,  "microwavegundw_upgraded_zm",   "m16_gl_upgraded_zm",      "",                        tacticle );
    register_coop_preset( "highround",   1,  "knife_ballistic_upgraded_zm",  "m16_gl_upgraded_zm",      "",                        tacticle );
    register_coop_preset( "highround",   2,  "m16_gl_upgraded_zm",           "ray_gun_upgraded_zm",     "",                        tacticle );
    register_coop_preset( "highround",   3,  "m16_gl_upgraded_zm",           "ray_gun_upgraded_zm",     "",                        tacticle );

    register_coop_preset( "speedrun",    0,  "microwavegundw_upgraded_zm",   "ray_gun_upgraded_zm",     "m16_gl_upgraded_zm",      tacticle );
    register_coop_preset( "speedrun",    1,  "knife_ballistic_upgraded_zm",  "ray_gun_upgraded_zm",     "m16_gl_upgraded_zm",      tacticle );
    register_coop_preset( "speedrun",    2,  "m16_gl_upgraded_zm",           "ray_gun_upgraded_zm",     "",                        tacticle );
    register_coop_preset( "speedrun",    3,  "m16_gl_upgraded_zm",           "ray_gun_upgraded_zm",     "",                        tacticle );

    register_melee_weapon( "bowie_knife_zm" );
    register_mine_trigger( "claymore_purchase" );
}