#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_cod5_prototype()
{
    tacticle = "zombie_cymbal_monkey";

    register_solo_preset( "highround",      "thundergun_zm",           "ray_gun_zm",       "zombie_thompson",   tacticle );

    register_coop_preset( "highround",  0,  "thundergun_zm",           "ray_gun_zm",       "zombie_thompson",   tacticle );
    register_coop_preset( "highround",  1,  "knife_ballistic_zm",      "ray_gun_zm",       "zombie_thompson",   tacticle );
    register_coop_preset( "highround",  2,  "crossbow_explosive_zm",   "ray_gun_zm",       "zombie_thompson",   tacticle );
    register_coop_preset( "highround",  3,  "cz75dw_zm",               "ray_gun_zm",       "zombie_thompson",   tacticle );

    register_coop_preset( "speedrun",   0,  "thundergun_zm",           "ray_gun_zm",       "hk21_zm",           tacticle );
    register_coop_preset( "speedrun",   1,  "ray_gun_zm",              "m72_law_zm",       "hk21_zm",           tacticle );
    register_coop_preset( "speedrun",   2,  "ray_gun_zm",              "m72_law_zm",       "hk21_zm",           tacticle );
    register_coop_preset( "speedrun",   3,  "ray_gun_zm",              "m72_law_zm",       "hk21_zm",           tacticle );
}