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
mapName <- GetMapName().tolower();

if (mapName == "rd-par1unexpected_encounter")
{
	NUM_DRONE_CROWDS = RandomInt(1, 3);
	NUM_PARASITE_CROWDS = RandomInt(1, 2);
	NUM_XENOMITE_CROWDS = 1;
	Convars.SetValue( "rm_prespawn_num_boomers", 1 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 1 );
}
else if (mapName == "asi-jac1-landingbay_02")
{
	DeleteSlomo();
}
else if (mapName == "rd-ocs1storagefacility")
{
	NUM_DRONE_CROWDS = RandomInt(1, 2);
	NUM_PARASITE_CROWDS = RandomInt(1, 2);
	NUM_XENOMITE_CROWDS = 1;
	Convars.SetValue( "rm_prespawn_num_boomers", 1 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 1 );
}
else if (mapName == "rd-par2hostile_places")
{
	NUM_DRONE_CROWDS = RandomInt(1, 2);
	NUM_PARASITE_CROWDS = RandomInt(1, 2);
	NUM_XENOMITE_CROWDS = 1;
	Convars.SetValue( "rm_prespawn_num_boomers", 2 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 1 );
}
else if (mapName == "asi-jac7-timorstation")
{
	NUM_DRONE_CROWDS = RandomInt(3, 5);
	NUM_PARASITE_CROWDS = RandomInt(3, 5);
	NUM_XENOMITE_CROWDS = RandomInt(1, 3);
	Convars.SetValue( "rm_prespawn_num_boomers", 5 );
	Convars.SetValue( "rm_prespawn_num_shieldbugs", 3 );
}

SpawnRandomExplosiveBarrels(8, MAX_TRIES);
SpawnRandomParasiteCrowds(NUM_PARASITE_CROWDS, MAX_TRIES);
SpawnRandomXenomiteCrowds(NUM_XENOMITE_CROWDS, MAX_TRIES);
// SpawnRandomDroneCrowds(NUM_DRONE_CROWDS, MAX_TRIES);

//xenomite <- null;
//while ( ( xenomite = Entities.FindByClassname( xenomite, "asw_parasite_defanged" ) ) != null ) {
//	NetProps.SetPropFloat( xenomite, "m_fSuicideTime", 1200 ); // increase suicide timer from 30 to 1200 = 20 minutes
//}

// ==================================================================
// =====================MINI HORDES =================================
// ==================================================================

UPDATE_INTERVAL <- 5;
miniHordeTimer <- 0;
nextMiniHorde <- RandomInt(20, 45);
function Update()
{	
	miniHordeTimer = miniHordeTimer + UPDATE_INTERVAL;
	if (miniHordeTimer >= nextMiniHorde)
	{
		Convars.ExecuteConCommand("asw_alien_horde 7");
		miniHordeTimer = 0;
		nextMiniHorde = RandomInt(20, 45);
	}
	return UPDATE_INTERVAL;
}
