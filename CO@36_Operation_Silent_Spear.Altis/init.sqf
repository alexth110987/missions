/*
	Initialization script for FW.

	Use this file if you want to run code at the start of the mission.
	If you want tasks to appear on the briefing screen, place the task creations below here.

	Global Commands can be used here, but be wary of locality issues. Do not spawn global effects "globally" (All clients)
	Example: Spawn a vehicle globally means, every single client will spawn a vehicle, resulting in.. a lot of vehicles.

	Server Commands should be within the isServer check.
*/
if(isServer) then {

		operator_3 allowFleeing 0;
		operator_3 setBehaviour "CARELESS";
		operator_3 setCombatMode "BLUE";
		operator_3 disableAI "ALL";
		operator_3 assignAsGunner VLS_3;
		operator_3 moveInGunner VLS_3;


		[DestroyObject_1, "Destroy The P-37 Radar", "Destroy P-37 Radar", "You need to Destroy the P-37 Radar Unit %1", "destroy", nil, true, true] spawn OKS_fnc_Destroy_Task;
	
};