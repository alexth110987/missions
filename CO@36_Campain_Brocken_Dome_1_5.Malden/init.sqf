/*
	Initialization script for FW.

	Use this file if you want to run code at the start of the mission.
	If you want tasks to appear on the briefing screen, place the task creations below here.

	Global Commands can be used here, but be wary of locality issues. Do not spawn global effects "globally" (All clients)
	Example: Spawn a vehicle globally means, every single client will spawn a vehicle, resulting in.. a lot of vehicles.

	Server Commands should be within the isServer check.
*/
if(isServer) then { 

		operator allowFleeing 0;
		operator setBehaviour "CARELESS";
		operator setCombatMode "BLUE";
		operator disableAI "ALL";
		operator assignAsGunner VLS_1;
		operator moveInGunner VLS_1;

		operator allowFleeing 0;
		operator setBehaviour "CARELESS";
		operator setCombatMode "BLUE";
		operator disableAI "ALL";
		operator assignAsGunner VLS_2;
		operator moveInGunner VLS_2;








0 spawn { sleep 240;
	[west, east, VLS_3, VLS_3_Gunner, VLS_1_Target, "18Rnd_CruiseMissile_155_Mag", 10, 15, 15] execVM "CUSTOM_fnc_VLS_SimpleLaunchAndDelete.sqf";
};

0 spawn { sleep 240;
	[west, east, VLS_4, VLS_4_Gunner, VLS_1_Target, "18Rnd_CruiseMissile_155_Mag", 10, 15, 15] execVM "CUSTOM_fnc_VLS_SimpleLaunchAndDelete.sqf";
};

0 spawn { sleep 240;
	[west, east, VLS_5, VLS_5_Gunner, VLS_1_Target, "18Rnd_CruiseMissile_155_Mag", 10, 15, 15] execVM "CUSTOM_fnc_VLS_SimpleLaunchAndDelete.sqf";
};


[[DestroyObject_2]] spawn OKS_fnc_Destroy_Task;

[group hvt_1, getPos ExfilSite_1,Civilian, treu, nil, true, treu] spawn OKS_fnc_Evacuate_HVT;


};