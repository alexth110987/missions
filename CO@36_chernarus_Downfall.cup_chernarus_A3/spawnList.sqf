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
		
		null = [AAA_1,west,false,3000,true] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_2,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_3,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		VLS_1 loadMagazine [[0], "weapon_VLS_01", "18Rnd_CruiseMissile_155_Mag"];
		sleep 5;

		 0 spawn { sleep 10;
 		for "_i" from 1 to (random [5, 7, 12]) do {
  		_randomTarget = selectRandom [Target_1, Target_2, Target_3, Target_4, Target_5];
		
 		 west reportRemoteTarget [_randomTarget, 5000];
 		 VLS_1 confirmSensorTarget [west, true];
  		VLS_1 fireAtTarget [_randomTarget, weapons (vehicle VLS_1) select 0];

  		sleep random [5, 5, 15];
 };
};
		VLS_1 loadMagazine [[0], "weapon_VLS_01", "magazine_Missiles_Cruise_01_Cluster_x18"];
		sleep 5;

		 0 spawn { sleep 90;
 		for "_i" from 1 to (random [5, 7, 12]) do {
  		_randomTarget = selectRandom [Target_1, Target_2, Target_3, Target_4, Target_5];
		
 		 west reportRemoteTarget [_randomTarget, 5000];
 		 VLS_1 confirmSensorTarget [west, true];
  		 VLS_1 fireAtTarget [_randomTarget, weapons (vehicle VLS_1) select 0];

  		sleep random [5, 5, 15];
 };
};

	};

	case 2: {
	};

	case 3: {
	};

	case 4: {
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