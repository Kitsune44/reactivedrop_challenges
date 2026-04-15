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

// ==================================================================
// =====================REFILL OFFHAND ==============================
// ==================================================================

offhandEntities <- [
	"asw_weapon_electrified_armor",
	"asw_weapon_flares",
	"asw_weapon_freeze_grenades",
	"asw_weapon_gas_grenades",
	"asw_weapon_grenades",
	"asw_weapon_hornet_barrage",
	"asw_weapon_jump_jet",
	"asw_weapon_laser_mines",
	"asw_weapon_medkit",
	"asw_weapon_mines",
	"asw_weapon_smart_bomb",
	"asw_weapon_stim",
	"asw_weapon_tesla_trap",
	"asw_weapon_ammo_satchel",
	"asw_weapon_buff_grenade",
	"asw_weapon_heal_grenade",
	"asw_weapon_heal_gun",
	"asw_weapon_healamp_gun"
];

function Update() 
{
	foreach ( classname in offhandEntities ) 
	{
		ent <- null;
		while ( ( ent = Entities.FindByClassname( ent, classname ) ) != null ) 
		{
			if (ent.Clip1() < ent.GetMaxAmmo1())
			{
				if ((ent.GetClassname() == "asw_weapon_heal_gun") || (ent.GetClassname() == "asw_weapon_healamp_gun"))
				{
					if (ent.Clip1() + 20 < ent.GetMaxAmmo1())
					{
						ent.SetClip1(ent.Clip1() + 20);
					}
					else
					{
						ent.SetClip1(ent.GetMaxAmmo1());
					}
				}
				else
				{
					ent.SetClip1( ent.Clip1() + 1 );
				}
			}
		}
	}
	return 45;
}

