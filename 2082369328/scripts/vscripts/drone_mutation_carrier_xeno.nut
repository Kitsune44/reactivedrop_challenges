// this modification of carrier makes parasite jump attack from dead drone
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

function CarrierDroneDied() {
	realParasite <- Director.SpawnAlienAt("asw_parasite_defanged", parasiteProp.GetOrigin(), parasiteProp.GetAngles());
	parasiteProp.Destroy();

	self.DisconnectOutput("OnDeath", "CarrierDroneDied");
	self.DisconnectOutput("OnIgnite", "CarrierDroneIgnited");
}

function CarrierDroneIgnited() {
	function ParasiteJumpAttack() {
		self.JumpAttack();
		self.DisconnectOutput("OnIgnite", "ParasiteJumpAttack");
	}

	realParasite <- Director.SpawnAlienAt("asw_parasite_defanged", parasiteProp.GetOrigin(), parasiteProp.GetAngles());
	realParasite.ValidateScriptScope();
	realParasite.GetScriptScope().ParasiteJumpAttack <- ParasiteJumpAttack;
	realParasite.ConnectOutput("OnIgnite", "ParasiteJumpAttack");
	EntFireByHandle(parasiteProp, "Ignite", "", 0, activator, caller);
	parasiteProp.Destroy();

	self.DisconnectOutput("OnDeath", "CarrierDroneDied");
	self.DisconnectOutput("OnIgnite", "CarrierDroneIgnited");
}

parasiteProp.SetOwner(self);

function RotateToFaceForward() {
	self.SetLocalAngles(0, 135, 0);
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
self.GetScriptScope().CarrierDroneDied <- CarrierDroneDied;
self.ConnectOutput("OnDeath", "CarrierDroneDied");
self.GetScriptScope().CarrierDroneIgnited <- CarrierDroneIgnited;
self.ConnectOutput("OnIgnite", "CarrierDroneIgnited");
