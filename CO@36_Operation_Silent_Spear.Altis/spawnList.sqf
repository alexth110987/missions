/*
	AUTHOR: GuzzenVonLidl
	Description:
		What case tha should be called for the zone player is in
	Usage:
		null = [1] spawn GW_Fnc_spawnList;
	Parameters:
		#0: Number:	Activate zone
	Returning Value:
		None
*/

#include "\OKS_GOL_Misc\script_Component.hpp"
#define	COMPONENT spawnList

if !(isServer) exitWith {false};

params [
	"_case"
];

SystemChat format ["GW_Fnc_spawnList Executed - Case: %1", _case];

switch (_case) do {

	case 1: {
		//Ambient Start

		//Civ
			
		//Ambient AAA

		null = [AAA_5,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_6,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_7,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		//VLS 
	sleep 30;
		[west, east, vls_1, gunner vls_1, vlstarget_1, "magazine_Missiles_Cruise_01_x18", 10, 15, 15] spawn OKS_fnc_VLS_SimpleLaunchAndDelete;
		[west, east, vls_2, gunner vls_2, vlstarget_1, "magazine_Missiles_Cruise_01_x18", 10, 15, 15] spawn OKS_fnc_VLS_SimpleLaunchAndDelete;
		
		//AirSpawn
	sleep 30;
		[getPos jetspawn_1, jetstrike_1, getPos jetexit_1, "USAF_A10", west, 200, ""] spawn OKS_fnc_AirStrike;
		[getPos jetspawn_2, jetstrike_1, getPos jetexit_1, "USAF_A10", west, 200, ""] spawn OKS_fnc_AirStrike;
		[getPos jetspawn_3, jetstrike_1, getPos jetexit_1, "USAF_A10", west, 200, ""] spawn OKS_fnc_AirStrike;

		//enamy AAA
		null = [AAA_1,east,false,2500,true] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_2,east,false,1500,true] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_4,east,false,750,true] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_8,east,false,3500,true] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_9,east,false,1500,true] spawn OKS_fnc_Ambient_AAA;
	};

	case 2: {
		//Pyrgos save Dockters  

		[HuntBase_1, HuntSpawn_1, HuntTrigger_1, 5, 60, east, 6, 90] spawn OKS_fnc_HuntBase;

		[AirBase_2, AirSpawn_2, AirHuntTrigger_2, east, "UK3CB_AAF_O_Mi8", 'paradrop', [2,1], 900, 20, 60, 5] spawn OKS_fnc_Airbase;

		[AirBase_1, AirSpawn_1, AirHuntTrigger_1, east, "UK3CB_AAF_O_Mi8", 'paradrop', [2,1], 900, 20, 60, 5] spawn OKS_fnc_Airbase;
		
	};

	case 3: {
		//Iraklia Orgen Transeport
	};

	case 4: {
		//Defent Kavala Hospitol	

		null = [beachLandingSpawn_1, beachLandingTarget_1, "RHICC_GREY", 10, west, "hunt", 1500, ""] spawn OKS_fnc_BeachLanding;
		null = [beachLandingSpawn_2, beachLandingTarget_2, "RHICC_GREY", 10, west, "hunt", 1500, ""] spawn OKS_fnc_BeachLanding;
	};

	case 5: {
	};

	case 6: {
	};

	case 7: {
	};

	case 8: {
	};

	case 9: {
	};

	case 10: {

		//VLS with boom  

	sleep 30;
		VLS_3 loadMagazine [[0],"weapon_VLS_01","18Rnd_CruiseMissile_155_Mag"];

		0 spawn { sleep 15;
 		for "_i" from 1 to (random [5, 7, 14]) do {
  		_randomTarget = selectRandom [Target_1, Target_2, Target_3, Target_4, Target_5];
		
 		west reportRemoteTarget [_randomTarget, 5000];
 		VLS_3 confirmSensorTarget [west, true];
  		VLS_3 fireAtTarget [_randomTarget, weapons (vehicle VLS_1) select 0];

  		sleep random [30, 35, 40];
 };
};
	};

	default {
		ERROR(FORMAT_1("Case missing: %1", _case));
	};
};
/*-----------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

/*
	GOL SCRIPT EXAMPLES:
	Link to README: https://github.com/oksmantv/Guerrillas-of-Liberations-Misc-Addon?tab=readme-ov-file#readme 
*/