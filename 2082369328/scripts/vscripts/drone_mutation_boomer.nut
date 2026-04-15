function CreateParticleFunc(flAliveTime, VecOrigin, VecAngles, strParticleClass, sAttach, iDelay, hSetParent)
{
	local hParticle = Entities.CreateByClassname("info_particle_system");
	hParticle.__KeyValueFromString("effect_name", strParticleClass);
	hParticle.__KeyValueFromString("start_active", "1");
	hParticle.SetOrigin(VecOrigin);
	hParticle.SetAnglesVector(VecAngles);
	hParticle.SetOwner(hSetParent);
	hParticle.Spawn();
	hParticle.Activate();
	if (hSetParent != "")
		DoEntFire("!self", "SetParent", "!activator", iDelay, hSetParent, hParticle);
	if (sAttach != "")
		DoEntFire("!self", "SetParentAttachment", sAttach, iDelay, hSetParent, hParticle);
	if (flAliveTime != "")
	    DoEntFire("!self", "Kill", "", flAliveTime, null, hParticle);
	return hParticle;
}

function CreateBoomerDrone()
{
	self.SetName("BoomerDrone" + self.GetName());
	local Particle = CreateParticleFunc("", self.GetOrigin(), Vector(0, 0, 0), "powerup_chemical_bullets", "blood_spray", 0, self);
	BoomerDroneFunc(self, Particle);
	
	Particle.ValidateScriptScope();
	Particle.GetScriptScope().ReenableParticleFunc <- function() {
		DoEntFire("!self", "Stop", "", 0, null, self);
		DoEntFire("!self", "Start", "", 0.1, null, self);
		return 5;
	}
	AddThinkToEnt(Particle, "ReenableParticleFunc");
}

function BoomerDroneFunc(hDrone, Particle)
{
	hDrone.ValidateScriptScope();
	//if (RandomInt(0, 2) > 0)
	//	DoEntFire("!self", "SetRelationship", "asw_marine D_FR", 0, null, hDrone);
	hDrone.GetScriptScope().hDrone <- hDrone;
	hDrone.GetScriptScope().Particle <- Particle;
	hDrone.GetScriptScope().CreateBlobFunc <- function(VecOrigin){
		local hBlob = Entities.CreateByClassname("asw_boomer_blob");		
		hBlob.SetOrigin(VecOrigin);
		hBlob.Spawn();
		hBlob.Activate();
		hBlob.SetOwner(hDrone);
		return hBlob;
	}
	hDrone.GetScriptScope().FrozenTime <- function(){
		local FrozenTime = NetProps.GetPropFloat(hDrone, "m_flFrozenTime");
		if (FrozenTime && FrozenTime > Time())
			return FrozenTime;
		else
			return false;
	}
	hDrone.GetScriptScope().BoomerDroneThinkFunc <- function(){
		local Counter = 0;
		local hEntity = null;
		
		if (!FrozenTime())
		{
			while((hEntity = Entities.FindInSphere(hEntity, hDrone.GetOrigin(), 700)) != null)
			{
				if (hEntity.GetClassname() == "asw_marine")
				{
					if (Counter >= 1)
						break;
					else {
						CreateBlobFunc(hDrone.GetOrigin() + Vector(0, 0, 5));
						Counter++
					}
				}
			}
		} else
			return FrozenTime() - Time();
		return 2;
	}
	AddThinkToEnt(hDrone, "BoomerDroneThinkFunc");
}

CreateBoomerDrone();
