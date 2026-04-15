IncludeScript("twosidedhordesenabler");
IncludeScript("reduce_rocket_gas_ff");
IncludeScript("shared_wb_utils");

// ==================================================================
// =====================RNG STUFF ===================================
// ==================================================================

local player_start = Entities.FindByClassname(0, "info_player_start");
local player_start_pos = Vector( 0, 0, 0 );
if (player_start)
{
	player_start_pos = player_start.GetOrigin()
	printl("player_start_pos found");
}

// spawn npc_antlionguard_normal at random node 
for( local i = 0; i < 50; i++ )
{
	local node_id = RandomInt( 0, InfoNodes.GetNumNodes() - 1 );
	local node_type = InfoNodes.GetNodeType( node_id );
	
	if ( node_type != NODE_GROUND )
		continue;
		
	if (FarFromSpawnOrTeleport( InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), 1000000 ) && 
		Director.ValidSpawnPoint(InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), Vector(-40,-40,   0),	Vector(40, 40, 72)) )
	{
		Director.SpawnAlienAt( "npc_antlionguard_normal", InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), Vector( 0, 0, 0 ) );
		printl("npc_antlionguard_normal spawned");
		break;
	}
	printl("Didn't spawn npc_antlionguard_normal");
}

// spawn npc_antlionguard_cavern at random node, 5 tries
for( local i = 0; i < 50; i++ )
{
	local node_id = RandomInt( 0, InfoNodes.GetNumNodes() - 1 );
	local node_type = InfoNodes.GetNodeType( node_id );
	
	if ( node_type != NODE_GROUND )
		continue;

	if (FarFromSpawnOrTeleport( InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), 1000000 ) && 
		Director.ValidSpawnPoint(InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), Vector(-40,-40,   0),	Vector(40, 40, 72)) )
	{
		Director.SpawnAlienAt( "npc_antlionguard_cavern", InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), Vector( 0, 0, 0 ) );
		printl("npc_antlionguard_cavern spawned");
		break;
	}
	printl("Didn't spawn npc_antlionguard_cavern");
}

// spawn 8 random barrels
local i = 0
while(i < 8)
{
	local node_id = RandomInt( 0, InfoNodes.GetNumNodes() - 1 );
	local node_type = InfoNodes.GetNodeType( node_id );
	
	if ( node_type != NODE_GROUND )
		continue;
	
	local barrel = Entities.CreateByClassname( "asw_barrel_explosive" );
	barrel.SetOrigin( InfoNodes.GetNodeOrigin( node_id ) + Vector(0, 0, 300.0) );
	barrel.SetAngles( RandomFloat(10, 350), RandomFloat(10, 350), RandomFloat(10, 350))
	barrel.SetName( "info_node_barrelspawn_" + i );
	barrel.Spawn();
	i++;
}

// spawn 3 crowds of 5 drones each at random node
i = 0
while(i < 3)
{
	local node_id = RandomInt( 0, InfoNodes.GetNumNodes() - 1 );
	local node_type = InfoNodes.GetNodeType( node_id );
	
	if ( node_type != NODE_GROUND )
		continue;

	if (FarFromSpawnOrTeleport( InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), 1000000 ))
	{
		Director.SpawnAlienBatch("asw_drone", 5, InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		//Director.SpawnAlienAt( "asw_drone", InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		//Director.SpawnAlienAt( "asw_drone", InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		//Director.SpawnAlienAt( "asw_drone", InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		//Director.SpawnAlienAt( "asw_drone", InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		//Director.SpawnAlienAt( "asw_drone", InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		i++;
	}
}

// spawn 3 crowds of parasites
i = 0
while(i < 3)
{
	local node_id = RandomInt( 0, InfoNodes.GetNumNodes() - 1 );
	local node_type = InfoNodes.GetNodeType( node_id );
	
	if ( node_type != NODE_GROUND )
		continue;
	
	if (FarFromSpawnOrTeleport( InfoNodes.GetNodePosition( node_id, HULL_MEDIUMBIG ), 1000000 ))
	{
		Director.SpawnAlienBatch("asw_parasite", 5, InfoNodes.GetNodePosition( node_id, HULL_WIDE_SHORT ) + Vector(RandomFloat(0, 50), RandomFloat(0, 50), RandomFloat(0, 50)), Vector( 0, 0, 0 ) );
		i++;
	}
}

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
