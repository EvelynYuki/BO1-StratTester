#include maps\_utility;
#include common_scripts\utility;

#include scripts\sp\_st_hooks;

zombie_death_event_hook( zombie )
{
	zombie waittill( "death" );

	// Strat Tester: count any zombies that die for now
	// TODO: need to figure out what flags there are to prevent bleedouts from counting
	level._st_round_kills++;

	// Need to check in case he got deleted earlier
	if ( !IsDefined( zombie ) )
	{
		return;
	}
	
	//Track all zombies killed
	level.global_zombies_killed++;

	//track stats on zombies killed by traps 
	if(isDefined(zombie.marked_for_death) && !isDefined(zombie.nuked))
	{
		level.zombie_trap_killed_count++;
	}
	
	zombie [[ getFunction( "maps/_zombiemode_spawner", "check_zombie_death_event_callbacks" ) ]]();

	// this gets called before the freezegun gets a chance to set freezegun_death, so we check whether it will do it
	if ( !zombie [[ getFunction( "maps/_zombiemode_weap_freezegun", "should_do_freezegun_death" ) ]]( zombie.damagemod ) )
	{
		zombie thread [[ getFunction( "maps/_zombiemode_audio", "do_zombies_playvocals" ) ]]( "death", zombie.animname );
		zombie thread [[ getFunction( "maps/_zombiemode_spawner", "zombie_eye_glow_stop" ) ]]();
	}

	if ( [[ getFunction( "maps/_zombiemode_weapons", "is_weapon_included" ) ]]( "freezegun_zm" ) )
	{
		zombie thread [[ getFunction( "maps/_zombiemode_weap_freezegun", "freezegun_clear_extremity_damage_fx" ) ]]();
		zombie thread [[ getFunction( "maps/_zombiemode_weap_freezegun", "freezegun_clear_torso_damage_fx" ) ]]();
	}

	// this is controlling killstreak voice over in the asylum.gsc
	if(isdefined (zombie.attacker) && isplayer(zombie.attacker) )
	{
		//this tracks the zombies killed by a player for stat tracking
		level.zombie_player_killed_count++;
		
		if(!isdefined ( zombie.attacker.killcounter))
		{
			zombie.attacker.killcounter = 1;
		}
		else
		{
			zombie.attacker.killcounter ++;
		}
		
		if ( IsDefined( zombie.sound_damage_player ) && zombie.sound_damage_player == zombie.attacker )
		{	
			zombie.attacker [[ getFunction( "maps/_zombiemode_audio", "create_and_play_dialog" ) ]]( "kill", "damage" );
		}

		zombie.attacker notify( "zom_kill", zombie );

		damageloc = zombie.damagelocation;
		damagemod = zombie.damagemod;
		attacker = zombie.attacker;
		weapon = zombie.damageWeapon;

		if ( zombie [[ getFunction( "maps/_zombiemode_weap_tesla", "enemy_killed_by_tesla" ) ]]() ||
		 	zombie [[ getFunction( "maps/_zombiemode_weap_thundergun", "enemy_killed_by_thundergun" ) ]]() ||
			is_true( zombie.microwavegun_death ) )
		{
			zombie.attacker.wonder_weapon_kills++;
		}

		bbPrint( "zombie_kills: round %d zombietype zombie damagetype %s damagelocation %s playername %s playerweapon %s playerx %f playery %f playerz %f zombiex %f zombiey %f zombiez %f",
				level.round_number, damagemod, damageloc, attacker.playername, weapon, attacker.origin, zombie.origin );
	}
	else
	{
		if(zombie.ignoreall && !is_true(zombie.marked_for_death)  )
		{
			level.zombies_timeout_spawn++;
		}
	}
		
	level notify( "zom_kill" );
	level.total_zombies_killed++;
}