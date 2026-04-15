IncludeScript("twosidedhordesenabler");
IncludeScript("reduce_rocket_gas_ff");
IncludeScript("shared_wb_utils");

ApplyStandartAsbiSettings();

// ==================================================================
// =====================RNG STUFF ===================================
// ==================================================================

MAX_TRIES <- 50;
NUM_DRONE_CROWDS <- RandomInt(2, 4);
NUM_PARASITE_CROWDS <- RandomInt(1, 5);
NUM_XENOMITE_CROWDS <- 2;
NUM_RANDOM_FIRES <- RandomInt(0, 3);
NUM_RANDOM_AMMO <- 0; //RandomInt(0, 3);
NUM_RANDOM_EGGS <- RandomInt(0, 15);
NUM_UBER_CROWD <- RandomInt(0, 2);
NUM_BARREL_PACKS <- RandomInt(2, 3);	// pack of 3 phys. or red barrels 
NUM_TOXIC_BARREL_PACKS <- RandomInt(1, 4);
NUM_WOOD_CRATE_PACKS <- RandomInt(3, 8);	// grey wooden crates
NUM_PAPER_CRATE_PACKS <- RandomInt(3, 8);
NUM_LASERABLE_ROCKS <- RandomInt(0, 5);

mapName <- GetMapName().tolower();


PrecacheEverything();
SpawnPathBlocks(mapName);

if (mapName == "rd-par1unexpected_encounter")
{
	NUM_DRONE_CROWDS = RandomInt(1, 3);
	NUM_PARASITE_CROWDS = RandomInt(1, 2);
	NUM_XENOMITE_CROWDS = 1;
	NUM_RANDOM_FIRES = 1;
	NUM_UBER_CROWD = RandomInt(0, 1);
	NUM_BARREL_PACKS = 1;
	NUM_TOXIC_BARREL_PACKS = 1;
	Convars.SetValue( "rm_prespawn_num_boomers", 1 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 1 );
}
else if (mapName == "asi-jac1-landingbay_02")
{
	NUM_RANDOM_FIRES = RandomInt(0, 2);
	DeleteSlomo();
}
else if (mapName == "rd-ocs1storagefacility")
{
	NUM_DRONE_CROWDS = RandomInt(1, 2);
	NUM_PARASITE_CROWDS = RandomInt(1, 2);
	NUM_XENOMITE_CROWDS = 1;
	NUM_RANDOM_FIRES = RandomInt(0, 1);
	NUM_UBER_CROWD = RandomInt(0, 1);
	NUM_BARREL_PACKS = 1;
	NUM_TOXIC_BARREL_PACKS = 1;
	Convars.SetValue( "rm_prespawn_num_boomers", 1 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 1 );
}
else if (mapName == "rd-par2hostile_places")
{
	NUM_DRONE_CROWDS = RandomInt(1, 2);
	NUM_PARASITE_CROWDS = RandomInt(1, 2);
	NUM_XENOMITE_CROWDS = 1;
	NUM_RANDOM_FIRES = RandomInt(0, 2);
	NUM_UBER_CROWD = RandomInt(0, 1);
	NUM_BARREL_PACKS = RandomInt(0, 2);
	NUM_TOXIC_BARREL_PACKS = RandomInt(0, 2);
	Convars.SetValue( "rm_prespawn_num_boomers", 2 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 1 );
}
else if (mapName == "asi-jac7-timorstation")
{
	NUM_DRONE_CROWDS = RandomInt(3, 5);
	NUM_PARASITE_CROWDS = RandomInt(3, 5);
	NUM_XENOMITE_CROWDS = RandomInt(1, 3);
	NUM_RANDOM_FIRES = RandomInt(0, 5);
	NUM_UBER_CROWD = RandomInt(0, 1);
	NUM_BARREL_PACKS <- RandomInt(2, 4);
	NUM_TOXIC_BARREL_PACKS <- RandomInt(2, 4);
	Convars.SetValue( "rm_prespawn_num_boomers", 5 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 3 );
}

SpawnRandomExplosiveBarrels(8, MAX_TRIES);
SpawnRandomPhysExplosiveBarrels(5, MAX_TRIES);	// yellow ones
SpawnBarrelPacks(NUM_BARREL_PACKS, MAX_TRIES);
SpawnRandomToxicBarrelPacks(NUM_TOXIC_BARREL_PACKS, MAX_TRIES);
SpawnRandomWoodCratePacks(NUM_WOOD_CRATE_PACKS, MAX_TRIES);
SpawnRandomPaperBoxPacks(NUM_PAPER_CRATE_PACKS, MAX_TRIES);
SpawnRandomLaserableRocks(NUM_LASERABLE_ROCKS, MAX_TRIES);
// SpawnRandomDroneCrowds(0, MAX_TRIES); // disabled for now, due to mini hordes enabled
SpawnRandomUberCrowds(NUM_UBER_CROWD, MAX_TRIES);
SpawnRandomParasiteCrowds(NUM_PARASITE_CROWDS, MAX_TRIES);
SpawnRandomXenomiteCrowds(NUM_XENOMITE_CROWDS, MAX_TRIES);
SpawnRandomFires(NUM_RANDOM_FIRES, MAX_TRIES);
SpawnRandomAmmo(NUM_RANDOM_AMMO, MAX_TRIES);
SpawnRandomEggs(NUM_RANDOM_EGGS, MAX_TRIES);


spawner <- null;
while( spawner = Entities.FindByClassname(spawner, "asw_spawner") )
{
	// change this spawner to not check clear state
	NetProps.SetPropBool( spawner, "m_bCheckSpawnIsClear", false );
	//NetProps.SetPropInt( spawner, "m_iAllowDirectorSpawns", true );
}

//bio <- null;
//while( bio = Entities.FindByClassname(bio, "asw_alien_goo") )
//{
//	bio.SetHealth(20)
//}



//xenomite <- null;
//while ( ( xenomite = Entities.FindByClassname( xenomite, "asw_parasite_defanged" ) ) != null ) {
//	NetProps.SetPropFloat( xenomite, "m_fSuicideTime", 1200 ); // increase suicide timer from 30 to 1200 = 20 minutes
//}

// ==================================================================
// =====================MINI HORDES =================================
// ==================================================================

function miniHordeSpawn(alienClass, numMin, numMax)
{
	local num_para = RandomInt(numMin, numMax);
	for (local k = 0; k < num_para; ++k)
	{
		Director.SpawnAlienAuto(alienClass);
	}
}

UPDATE_INTERVAL <- 5;
miniHordeTimer <- 0;
nextMiniHorde <- RandomInt(20, 45);
function Update()
{	
	miniHordeTimer = miniHordeTimer + UPDATE_INTERVAL;
	if (miniHordeTimer >= nextMiniHorde)
	{
		Convars.ExecuteConCommand("asw_alien_horde 7");
		
		subHordeType <- RandomInt(0, 8);
		
		if (subHordeType == 0)
		{
			miniHordeSpawn("asw_parasite", 3, 6);
		}
		else if (subHordeType == 1)
		{
			miniHordeSpawn("asw_parasite_defanged", 4, 7);
		}
		else if (subHordeType == 2)
		{
			miniHordeSpawn("asw_shaman", 2, 3);
		}
		else if (subHordeType == 3)
		{
			miniHordeSpawn("asw_buzzer", 3, 6);
		}
		else if (subHordeType == 4)
		{
			miniHordeSpawn("asw_boomer", 4, 6);
		}
		else if (subHordeType == 5)
		{
			miniHordeSpawn("asw_mortarbug", 2, 4);
		}
		else if (subHordeType == 6)
		{
			miniHordeSpawn("asw_harvester", 1, 3);
		}
		else if (subHordeType == 7)
		{
			miniHordeSpawn("asw_drone_uber", 3, 6);
		}
		else if (subHordeType == 8)
		{
			miniHordeSpawn("asw_shieldbug", 1, 2);
		}

		miniHordeTimer = 0;
		nextMiniHorde = RandomInt(20, 45);
	}
	return UPDATE_INTERVAL;
}


// Boomer drones

function OnGameEvent_entity_killed(params)
{
	local hAlien = EntIndexToHScript(params["entindex_killed"]);
	if (!hAlien)
		return;
	
	if (hAlien.GetName().len() == 11)
	{
		switch (hAlien.GetName().slice(0, 11))
		{
			case "BoomerDrone":
				hAlien.ValidateScriptScope();
				hAlien.GetScriptScope().BoomerDroneDied <- function()
				{
					if (!FrozenTime())
					{
						local blob1 = CreateBlobFunc(self.GetOrigin() + Vector(5, -5, 5));
						local blob2 = CreateBlobFunc(self.GetOrigin() + Vector(5, 5, 5));
						local blob3 = CreateBlobFunc(self.GetOrigin() + Vector(-5, -5, 5));
						local blob4 = CreateBlobFunc(self.GetOrigin() + Vector(-5, 5, 5));
						local blob5 = CreateBlobFunc(self.GetOrigin() + Vector(0, 0, 5));
						
						blob1.SetVelocity(blob1.GetUpVector() * 150 + Vector(30, -40, 60));
						blob2.SetVelocity(blob2.GetUpVector() * 150 + Vector(40, 20, 60));
						blob3.SetVelocity(blob3.GetUpVector() * 150 + Vector(-20, -30, 60));
						blob4.SetVelocity(blob4.GetUpVector() * 150 + Vector(-30, 30, 60));
						blob5.SetVelocity(blob5.GetUpVector() * 150 + Vector(-10, 60, 60));
					}

					Particle.Destroy();
					self.DisconnectOutput("OnUser1", "BoomerDroneDied");
					self.Destroy();
				}
				hAlien.ConnectOutput("OnUser1", "BoomerDroneDied");
				DoEntFire("!self", "FireUser1", "", 0, null, hAlien);
				break;
		}
	}
}

function OnGameplayStart()
{
	marine <- null;
	while ( ( marine = Entities.FindByClassname( marine, "asw_marine" ) ) != null ) 
	{
		for ( local weapon = marine.FirstMoveChild(); weapon != null; weapon = weapon.NextMovePeer() ) 
		{
			if ( weapon.GetClassname() == "asw_weapon_hornet_barrage")
			{
				weapon.SetClip1(5)
			}
		}
	}
}
