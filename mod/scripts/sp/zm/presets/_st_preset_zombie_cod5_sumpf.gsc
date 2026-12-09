#include scripts\sp\zm\_st_zm_weapons;

preset_zombie_cod5_sumpf()
{
    tactical = "zombie_cymbal_monkey";

    register_solo_preset( "highround",       "tesla_gun_zm",   "cz75dw_zm",       "zombie_thompson",   tactical );
    register_solo_preset( "speedrun",        "tesla_gun_zm",   "ray_gun_zm",      "hk21_zm",           tactical );
    register_solo_preset( "instas",          "tesla_gun_zm",   "zombie_stg44",    "zombie_thompson",   tactical );

    register_coop_preset( "highround",   0,  "tesla_gun_zm",   "cz75dw_zm",       "zombie_thompson",   tactical );
    register_coop_preset( "highround",   1,  "cz75dw_zm",      "zombie_thompson", "",                  tactical );
    register_coop_preset( "highround",   2,  "cz75dw_zm",      "zombie_thompson", "",                  tactical );
    register_coop_preset( "highround",   3,  "cz75dw_zm",      "zombie_thompson", "",                  tactical );

    register_coop_preset( "speedrun",    0,  "tesla_gun_zm",   "ray_gun_zm",      "hk21_zm",           tactical );
    register_coop_preset( "speedrun",    1,  "hk21_zm",        "ray_gun_zm",      "commando_zm",       tactical );
    register_coop_preset( "speedrun",    2,  "hk21_zm",        "ray_gun_zm",      "commando_zm",       tactical );
    register_coop_preset( "speedrun",    3,  "hk21_zm",        "ray_gun_zm",      "commando_zm",       tactical );

    register_coop_preset( "instas",      0,  "tesla_gun_zm",   "zombie_stg44",    "zombie_thompson",   tactical );
    register_coop_preset( "instas",      1,  "cz75dw_zm",      "zombie_stg44",    "zombie_thompson",   tactical );
    register_coop_preset( "instas",      2,  "cz75dw_zm",      "zombie_stg44",    "zombie_thompson",   tactical );
    register_coop_preset( "instas",      3,  "cz75dw_zm",      "zombie_stg44",    "zombie_thompson",   tactical );

    register_mine_trigger( "betty_purchase" );
}