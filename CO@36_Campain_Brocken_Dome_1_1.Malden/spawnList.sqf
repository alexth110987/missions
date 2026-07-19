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
	};

	case 2: {
	};

	case 3: {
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
  		_randomTarget = selectRandom [Target_5, Target_6, Target_7];
		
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