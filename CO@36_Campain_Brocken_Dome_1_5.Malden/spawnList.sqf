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
		//AAA At Base
		sleep 300;
		null = [AAA_11,west,false,100,false] spawn OKS_fnc_Ambient_AAA;
		sleep 5;
		null = [AAA_7,west,false,100,false] spawn OKS_fnc_Ambient_AAA;
		sleep 5;
		null = [AAA_6,west,false,100,false] spawn OKS_fnc_Ambient_AAA;
		sleep 5;
		null = [AAA_19,west,false,100,false] spawn OKS_fnc_Ambient_AAA;
		sleep 5;
		null = [AAA_20,west,false,100,false] spawn OKS_fnc_Ambient_AAA;

		//Halodrop
		[AirBase_1, AirSpawn_1, AirHuntTrigger_1, east, "UK3CB_MDF_O_C130J_NAVY", 'paradrop', [2,1], 900, 50, 90, 5] spawn OKS_fnc_Airbase;

		//Hunterbase
		[HuntBase_1, HuntSpawn_1, HuntTrigger_1, 5, 900, east, 6, 120] spawn OKS_fnc_HuntBase;

		//enamy AAA 
		null = [AAA_1,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_2,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_4,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_3,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		//
		null = [AAA_5,east,false,1000,true] spawn OKS_fnc_Ambient_AAA;

		//enamy Arty
		null = [east,Arty_9,getpos ArtyTarget_1,5,60,30,treu] spawn OKS_fnc_ArtyFire;
		null = [east,Arty_7,getpos ArtyTarget_2,5,60,30,treu] spawn OKS_fnc_ArtyFire;

	};

	case 2: {
		
		
	};

	case 3: {
		//enamy AAA
		null = [AAA_8,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_9,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_10,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_13,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		//
		null = [AAA_12,east,false,1000,true] spawn OKS_fnc_Ambient_AAA;
	};

	case 4: {
	};

	case 5: {
		//VLS Targets

		VLS_1 loadMagazine [[0], "weapon_VLS_01", "18Rnd_CruiseMissile_155_Mag"];

		0 spawn { sleep 5;
 		for "_i" from 1 to (random [5, 6, 8]) do {
  		_randomTarget = selectRandom [Target_1, Target_2, Target_3];
		
 		west reportRemoteTarget [_randomTarget, 5000];
 		VLS_1 confirmSensorTarget [west, true];
  		VLS_1 fireAtTarget [_randomTarget, weapons (vehicle VLS_1) select 0];

  		sleep random [30, 35, 40];
 };
};

		VLS_2 loadMagazine [[0], "weapon_VLS_01", "18Rnd_CruiseMissile_155_Mag"];

		0 spawn { sleep 15;
 		for "_i" from 1 to (random [5, 6, 8]) do {
  		_randomTarget = selectRandom [Target_1, Target_2, Target_3];
		
 		west reportRemoteTarget [_randomTarget, 5000];
 		VLS_2 confirmSensorTarget [west, true];
  		VLS_2 fireAtTarget [_randomTarget, weapons (vehicle VLS_1) select 0];

  		sleep random [30, 35, 40];
 };
};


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