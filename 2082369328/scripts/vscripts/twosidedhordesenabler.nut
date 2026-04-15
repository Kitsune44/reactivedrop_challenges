
function OnGameplayStart()
{
	marine <- 0
	count <- 0
	while ((marine = Entities.FindByClassname(marine, "asw_marine")) != null && count < 10)
	{
		count++
	}
	if (count > 5)
	{
		printl("Enabling two sided hordes as we have " + count + " marines");
		Convars.SetValue( "rd_horde_two_sided", 1 );
	}
}
