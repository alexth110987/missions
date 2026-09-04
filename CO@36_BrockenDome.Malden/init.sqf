/*
	Initialization script for FW.

	Use this file if you want to run code at the start of the mission.
	If you want tasks to appear on the briefing screen, place the task creations below here.

	Global Commands can be used here, but be wary of locality issues. Do not spawn global effects "globally" (All clients)
	Example: Spawn a vehicle globally means, every single client will spawn a vehicle, resulting in.. a lot of vehicles.

	Server Commands should be within the isServer check.
*/
if(isServer) then {

	[[DestroyObject_1]] spawn OKS_fnc_Destroy_Task;
	[[DestroyObject_2]] spawn OKS_fnc_Destroy_Task;

	[[DestroyObject_3]] spawn OKS_fnc_Destroy_Task;
	[[DestroyObject_4]] spawn OKS_fnc_Destroy_Task;
	[[DestroyObject_5]] spawn OKS_fnc_Destroy_Task;

	[[DestroyObject_6]] spawn OKS_fnc_Destroy_Task;

	[[DestroyObject_7]] spawn OKS_fnc_Destroy_Task;

	[[DestroyObject_8]] spawn OKS_fnc_Destroy_Task;
	
};