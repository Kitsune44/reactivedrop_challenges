// this modification of carrier makes parasite jump attack from damaged drone
// "NPC" {
//     "AlienClass"    "asw_drone"
//     "VScript"       "drone_mutation_carrier_xeno"
// }


//parasiteProp <- CreateProp("prop_dynamic", self.GetOrigin(), "models/aliens/parasite/parasite.mdl", 17);
parasiteProp <- Entities.CreateByClassname("prop_dynamic");
parasiteProp.SetOrigin( self.GetOrigin() );
parasiteProp.SetModel( "models/aliens/parasite/parasite.mdl" );
NetProps.SetPropInt(parasiteProp, "m_bDisableBoneFollowers", 1);
NetProps.SetPropString(parasiteProp, "m_iszDefaultAnim", "Infest_Attack");
NetProps.SetPropInt(parasiteProp, "m_nSolidType", 0);
EntFireByHandle(parasiteProp, "SetBodyGroup", "1", 0, self, self);
parasiteProp.Spawn();

function CarrierXenoDroneDamaged() 
{
	if (parasiteProp == null)
	{
		//printl("parasiteProp is NULL");
	}
	else
	{
		vecOrigin <- parasiteProp.GetOrigin();
		vecAngles <- parasiteProp.GetAngles();
		vecForward <- parasiteProp.GetMoveParent().GetForwardVector();
		parasiteProp.Destroy();
		realParasite <- Entities.CreateByClassname( "asw_parasite_defanged" );		
		realParasite.SetOrigin( vecOrigin + Vector(0, 0, 40) - vecForward * 40);
		realParasite.SetAnglesVector( vecAngles );
		NetProps.SetPropInt( realParasite, "m_spawnflags", 516 );	// these are default Hammer flags, makes sure "Fall to ground" is checked, otherwise xeno instantly teleports to ground
		realParasite.Spawn();
		realParasite.Activate();
		realParasite.JumpUp();

		self.DisconnectOutput("OnDamaged", "CarrierXenoDroneDamaged");
	}
}

parasiteProp.SetOwner(self);

function RotateToFaceForward() 
{
	self.SetLocalAngles(0, 90, 0);
	self.DisconnectOutput("OnUser1", "RotateToFaceForward");
}

parasiteProp.ValidateScriptScope();
parasiteProp.GetScriptScope().RotateToFaceForward <- RotateToFaceForward;

EntFireByHandle(parasiteProp, "SetDefaultAnimation", "ragdoll", 0, self, self);
EntFireByHandle(parasiteProp, "SetAnimation", "ragdoll", 0, self, self);
EntFireByHandle(parasiteProp, "DisableShadow", "", 0, self, self);
EntFireByHandle(parasiteProp, "SetParent", "!activator", 0, self, self);
EntFireByHandle(parasiteProp, "SetParentAttachment", "blood_spray", 0, self, self);

parasiteProp.ConnectOutput("OnUser1", "RotateToFaceForward");
EntFireByHandle(parasiteProp, "FireUser1", "", 0, self, self);

self.ValidateScriptScope();
self.GetScriptScope().CarrierXenoDroneDamaged <- CarrierXenoDroneDamaged;
self.ConnectOutput("OnDamaged", "CarrierXenoDroneDamaged");
