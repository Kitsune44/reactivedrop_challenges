mapName <- GetMapName().tolower();

// ==================================================================
// ===================== REDUCE FF FROM HORNETS, GAS ================
// ==================================================================
function OnTakeDamage_Alive_Any( victim, inflictor, attacker, weapon, damage, damageType, ammoName ) 
{
	if (mapName == "asi-jac2-deima")
	{
		if (inflictor != null && inflictor.GetClassname() == "asw_sentry_top_machinegun")
		{
			if ( victim != null && victim.GetClassname() == "asw_marine")
			{
				local p = inflictor.GetMoveParent();
				if (p != null)
				{
					if (p.GetClassname() != "asw_sentry_base")
						damage = 1;
				}
			}
		}
	}

	// ===================== REDUCE FF FROM HORNET & SMARTBOMB ======
	if (attacker != null && attacker.GetClassname() == "asw_marine")
		if ( victim != null && victim.GetClassname() == "asw_marine")
			if (inflictor != null && inflictor.GetClassname() == "asw_rocket")
				if (weapon != null && (weapon.GetClassname() == "asw_weapon_hornet_barrage" || weapon.GetClassname() == "asw_weapon_smart_bomb"))
				{
					damage = 10;
				}
	
	// ===================== REDUCE FF GAS GRENADE =================
	if (attacker != null && attacker.GetClassname() == "asw_marine")
		if ( victim != null && victim.GetClassname() == "asw_marine")
			if (inflictor != null && inflictor.GetClassname() == "asw_radiation_volume")
				if (weapon != null && weapon.GetClassname() == "asw_gas_grenade_projectile")
				{
					damage = 10;
				}
	// ==== REDUCE HAND GRENADE AND LASER MINE DMG AGAINST QUEEN====
	if (victim != null && victim.GetClassname() == "asw_queen")
		if (inflictor != null && (inflictor.GetClassname() == "asw_grenade_cluster" || inflictor.GetClassname() == "asw_laser_mine"))
		{
			damage = 100;
		}
		
	return damage;
}
