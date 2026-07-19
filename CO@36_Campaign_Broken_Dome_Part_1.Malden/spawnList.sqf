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

		// start off game 

		sleep 30;

		null = [AAA_7,west,false,1500,true] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_20,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_19,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_6,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_11,west,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [west,Arty_2,getpos ArtyTarget_1,7,300,30,false] spawn OKS_fnc_ArtyFire;
		sleep 5;
		null = [west,Arty_3,getpos ArtyTarget_2,7,300,30,false] spawn OKS_fnc_ArtyFire;
		sleep 5;
		null = [west,Arty_4,getpos ArtyTarget_3,7,300,30,false] spawn OKS_fnc_ArtyFire;
		sleep 5;
		null = [west,Arty_5,getpos ArtyTarget_4,7,300,30,false] spawn OKS_fnc_ArtyFire;
		sleep 5;
		null = [west,Arty_6,getpos ArtyTarget_5,7,300,30,false] spawn OKS_fnc_ArtyFire;

		sleep 120;

		[getPos SpawnPos_1,getPos MoveToPos_1,"USAF_A10",west,true,"MOVE",125] spawn OKS_fnc_AirSpawn;

		[getPos SpawnPos_2,getPos MoveToPos_2,"USAF_A10",west,true,"MOVE",125] spawn OKS_fnc_AirSpawn;

		[getPos SpawnPos_3,getPos MoveToPos_3,"USAF_A10",west,true,"MOVE",125] spawn OKS_fnc_AirSpawn;

		sleep 25;

		[getPos SpawnPos_1,getPos MoveToPos_1,"USAF_A10",west,true,"MOVE",125] spawn OKS_fnc_AirSpawn;

		[getPos SpawnPos_2,getPos MoveToPos_2,"USAF_A10",west,true,"MOVE",125] spawn OKS_fnc_AirSpawn;

		[getPos SpawnPos_3,getPos MoveToPos_3,"USAF_A10",west,true,"MOVE",125] spawn OKS_fnc_AirSpawn;

		null = [AAA_13,east,false,2500,true] spawn OKS_fnc_Ambient_AAA;
		
	};

	case 2: {

		// AAA for Isaro Installation

		null = [AAA_17,east,false,500,false] spawn OKS_fnc_Ambient_AAA;
		null = [AAA_18,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		[[],[["UK3CB_AAF_O_Bell412_Armed_dynamicLoadout",[1971.5,1629.17,7.62939e-06],0,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["commander",-1,[3]]],[[6,["AAF",1]],[7,["AddRocketLaunchers",0,"AddGuns",0,"AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",1,"AddWinch",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[8,["PylonRack_12Rnd_PG_missiles","PylonRack_12Rnd_PG_missiles",""]],[351,false]]]],[[[6243.81,7054.41,0],[[0,"Loiter"],[1,"COMBAT"],[2,"YELLOW"],[4,"COLUMN"],[5,"NORMAL"]]]],east] call GW_Common_fnc_spawnGroup;

	};

	case 3: {

		// Military Air base - Bosquet & Military Maintenance Base - Bosquet

		// Arty unit's

		null = [east,Arty_7,getpos ArtyTarget_6,15,240,30,false] spawn OKS_fnc_ArtyFire;

		null = [east,Arty_8,getpos ArtyTarget_7,15,240,30,false] spawn OKS_fnc_ArtyFire;

		null = [east,Arty_9,getpos ArtyTarget_8,15,240,30,false] spawn OKS_fnc_ArtyFire;

		null = [east,Arty_10,getpos ArtyTarget_9,15,300,30,false] spawn OKS_fnc_ArtyFire;

		null = [east,Arty_11,getpos ArtyTarget_10,5,120,30,false] spawn OKS_fnc_ArtyFire;

		// AAA east - Airfield

		sleep 60;

		null = [AAA_1,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_5,east,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_4,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_2,east,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_3,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_12,east,false,1500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_8,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_14,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		sleep 10;

		null = [AAA_16,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

	};

	case 4: { 

		// Static Unit's

		[[[[1625.88,1658.65,4.56029],179,"Auto",[[301,0]],"sl"],[[1627.13,1655.69,4.5228],179,"Auto",[[301,0]],"g"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1645.11,1674.51,1.23522],138,"Auto",[[301,0]],"sl"],[[1643.74,1681.08,0.978729],218,"Auto",[[301,0]],"r"],[[1646.25,1671.96,3.78561],167,"Auto",[[301,0]],"mmg"],[[1649.57,1679.89,2.6034],230,"Auto",[[301,0]],"r"],[[1638.94,1673.59,2.57613],173,"Auto",[[301,0]],"ar"],[[1639.3,1681.33,1.90916],56,"Auto",[[301,0]],"mat"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1663.63,1663.59,2.06891],203,"Auto",[[301,0]],"ftl"],[[1664.79,1661.67,4.19023],78,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1672.7,1627.4,2.63266],212,"Auto",[[301,0]],"sl"],[[1672.93,1631.12,4.19747],355,"Auto",[[301,0]],"mat"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1691.49,1614.91,0.712265],262,"Auto",[[301,0]],"sl"],[[1689.6,1617.87,3.17807],82,"Auto",[[301,0]],"r"],[[1686.79,1609.3,1.60323],101,"Auto",[[301,0]],"mmg"],[[1686.88,1609.66,4.13152],2,"Auto",[[301,0]],"g"],[[1697.69,1615.66,0.00708771],299,"Auto",[[301,0]],"g"],[[1697.1,1607.93,0.969574],234,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1710.73,1632.34,4.36026],212,"Auto",[[301,0]],"ftl"],[[1709.41,1635.39,4.04723],212,"Auto",[[301,0]],"g"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1713.08,1690.35,2.76382],255,"Auto",[[301,0]],"ftl"],[[1715.55,1687.94,2.90433],196,"Auto",[[301,0]],"mmg"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1723.16,1713.48,0],195,"Auto",[[301,0]],"ftl"],[[1721.63,1698.38,0],195,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[1736.5,1703.65,0.0452347],120,"Auto",[[301,0]],"sl"],[[1738.75,1702.65,0.0214462],165,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;

		[[],[["UK3CB_AAF_O_PKM_High",[1756.2,1693.31,-0.0368652],95,[["gunner",-1,[0]]],[[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;

		[[[[1684.22,1619.57,0],215,[[301,0]],"ftl"],[[1686.67,1617.84,0],215,[[301,0]],"ar"]],[],[[[1680.44,1615.99,0],[[0,"Move"]]],[[1677.36,1621.52,7.62939e-06],[[0,"Move"]]],[[1687.18,1627.04,2.28882e-05],[[0,"Move"]]],[[1688.37,1639.58,0],[[0,"Move"]]],[[1695.77,1644.6,0],[[0,"Move"]]],[[1706.81,1626.63,1.52588e-05],[[0,"Move"]]],[[1691.58,1633.64,-7.62939e-06],[[0,"Move"]]],[[1680.51,1616.51,-7.62939e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1714.51,1649.99,7.62939e-06],0,[[301,0]],"ftl"],[[1719.51,1644.99,7.62939e-06],0,[[301,0]],"ar"],[[1709.51,1644.99,0],0,[[301,0]],"g"],[[1724.51,1639.99,7.62939e-06],0,[[301,0]],"mat"]],[],[[[1728.6,1656.38,0],[[0,"Move"]]],[[1739.95,1677.48,3.05176e-05],[[0,"Move"]]],[[1730.96,1687.34,1.52588e-05],[[0,"Move"]]],[[1713.81,1675.03,0],[[0,"Move"]]],[[1718.76,1657.85,0],[[0,"Move"]]],[[1740.98,1659.21,0],[[0,"Move"]]],[[1745.46,1641.54,0],[[0,"Move"]]],[[1727.68,1634.09,0],[[0,"Move"]]],[[1721.43,1643.63,7.62939e-06],[[0,"Move"]]],[[1728.38,1654.86,7.62939e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		

		[HuntBase_2, HuntSpawn_2, HuntTrigger_2, 5, 350, east, 6, 60] spawn OKS_fnc_HuntBase;

		null = [AAA_23,east,false,500,false] spawn OKS_fnc_Ambient_AAA;

		[searchlight_1, east] spawn OKS_fnc_SearchLight;

		null = [AAA_22,east,true,500,true] spawn OKS_fnc_Ambient_AAA;

		null = [AAA_21,east,true,500,true] spawn OKS_fnc_Ambient_AAA;

		_helicopterFlyByRef = [heli_spawn_4, heli_endpoint_4,west, ["RHS_CH_47F_10_cargo"],true, [240, 180], 100, "STEALTH", true, 3, 30] call OKS_fnc_AI_HelicopterFlyBy;

	};

	case 5: {

		// Isaro Installation

		[[],[["UK3CB_AAF_O_BTR60",[4967.64,7951.6,0],317,[["driver",-1,[]],["gunner",-1,[0]]],[[7,["crate_l1_unhide",0,"crate_l2_unhide",0,"crate_l3_unhide",0,"crate_l4_unhide",1,"crate_r1_unhide",0,"crate_r2_unhide",1,"crate_r3_unhide",0,"crate_r4_unhide",1,"water_1_unhide",0,"water_2_unhide",0,"wheel_1_unhide",0,"wheel_2_unhide",0]],[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;
		[[[[4955.45,7945.28,0],71,"Auto",[[301,0]],"ftl"],[[4964.22,7957.32,0],310,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_PKM_High",[4956.67,7943.45,2.78488],143,[["gunner",-1,[0]]],[[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;
		[[[[5031.62,7869.71,0.828796],241,"Auto",[[301,0]],"sl"],[[5028.44,7871.21,3.29636],84,"Auto",[[301,0]],"ar"],[[5030.64,7862.45,0.835571],109,"Auto",[[301,0]],"mat"],[[5028.71,7862.55,0.776581],252,"Auto",[[301,1]],"ag"],[[5036.46,7873.65,0.865326],299,"Auto",[[301,0]],"r"],[[5040.09,7866.8,1.09558],237,"Auto",[[301,0]],"g"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[5036.02,7896.53,4.26678],245,"Auto",[[301,0]],"sl"],[[5038.21,7894.74,4.42621],128,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[4954.65,7882.65,4.20459],266,"Auto",[[301,0]],"sl"],[[4952.06,7884.24,4.44473],171,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[4980.98,7907.82,4.32138],298,"Auto",[[301,0]],"sl"],[[5006.6,7874.24,4.33911],14,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[4980.82,7911.25,4.25739],235,"Auto",[[301,0]],"ftl"],[[5006.71,7870.93,4.35223],186,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[4932.38,7910.79,0],158,[[301,0]],"ftl"],[[4935.17,7911.91,0],158,[[301,0]],"r"]],[],[[[4964.94,7913.37,6.10352e-05],[[0,"Move"]]],[[4969.2,7899.78,-3.05176e-05],[[0,"Move"]]],[[4987.95,7902.17,0],[[0,"Move"]]],[[5001.42,7880.91,0],[[0,"Move"]]],[[5021.88,7881.61,-6.10352e-05],[[0,"Move"]]],[[5001.86,7882.12,0],[[0,"Move"]]],[[4988.98,7903.02,0],[[0,"Move"]]],[[4968.16,7901.44,0],[[0,"Move"]]],[[4962.54,7914.26,0],[[0,"Move"],[1,"AWARE"],[2,"WHITE"],[5,"LIMITED"]]],[[4937.17,7909.79,-3.05176e-05],[[0,"Move"]]],[[4961.79,7914.13,3.05176e-05],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[4920.44,7828.94,0],195,[[301,0]],"sl"],[[4923.44,7828.94,0],34,[[301,0]],"g"],[[4926.44,7828.94,0],204,[[301,0]],"mmg"],[[4920.44,7831.94,0],266,[[301,0]],"r"],[[4923.44,7831.94,0],151,[[301,0]],"g"],[[4926.44,7831.94,0],149,[[301,0]],"r"]],[],[[[4918.52,7838.88,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[4855.79,7903.71,0],[[0,"Move"],[6,[0,3,6]]]],[[4830.08,7974.35,0],[[0,"Move"],[6,[0,3,6]]]],[[4960.36,8037.9,0],[[0,"Move"],[6,[0,3,6]]]],[[5064.19,8005.51,0],[[0,"Move"],[6,[0,3,6]]]],[[5054.74,7834.36,0],[[0,"Move"],[6,[0,3,6]]]],[[4919.67,7838.49,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[4997.83,7844.74,0],208,"Auto",[[301,0]],"sl"],[[4982.14,7837.78,0],208,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_MTLB_KPVT",[4982.98,7843.81,0],183,[["driver",-1,[]],["commander",-1,[0]],["gunner",-1,[1]]],[[6,["AAF",1]],[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_Bell412_Armed",[4917.8,7916.36,3.05176e-05],0,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["commander",-1,[3]]],[[6,["AAF",1]],[7,["AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",1,"AddWinch",0,"AddRocketLaunchers",0,"AddGuns",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[351,false]]]],[[[4607.85,8392.1,0],[[0,"Move"],[1,"COMBAT"],[2,"YELLOW"],[5,"LIMITED"]]],[[5066.04,8541.8,0.00012207],[[0,"Move"]]],[[5482.89,8241.27,39.1582],[[0,"Move"]]],[[5621.09,7766.35,3.05176e-05],[[0,"Move"]]],[[5429.34,7359,3.05176e-05],[[0,"Move"]]],[[5121.37,7247.22,6.10352e-05],[[0,"Move"]]],[[4699.69,7301.06,0],[[0,"Move"]]],[[4400.23,7594.89,9.15527e-05],[[0,"Move"]]],[[4369.32,8031.24,6.10251],[[0,"Move"]]],[[4595.93,8382.98,6.10352e-05],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_PKM_High",[4922.37,7941.16,2.80795],232,[["gunner",-1,[0]]],[[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_PKM_High",[4997.78,7842.58,2.77777],0,[["gunner",-1,[0]]],[[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_Bell412_Radar",[9798.02,5209.68,54.1934],162,[["driver",-1,[]],["commander",-1,[0]],["commander",-1,[1]]],[[6,["AAF",1]],[7,["AddWinch",0,"AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[351,false]]]],[[[4979.29,7929.87,0],[[0,"Loiter"],[1,"COMBAT"],[2,"GREEN"],[5,"LIMITED"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[5023.61,7894.89,0],108,"Auto",[[301,0]],"sl"],[[5017.66,7889.85,0.613861],108,"Auto",[[301,1]],"ag"],[[5036.75,7879.55,0.766998],108,"Auto",[[301,0]],"mmg"],[[5014.9,7870.78,0.723267],108,"Auto",[[301,0]],"r"],[[4955.28,7896.99,3.05176e-05],108,"Auto",[[301,0]],"ar"],[[4971.49,7889.41,0],108,"Auto",[[301,0]],"r"],[[4907.59,7905.71,0.0490112],108,"Auto",[[301,0]],"mmg"],[[4951.32,7906.86,0],108,"Auto",[[301,0]],"r"],[[4915.25,7900.35,0],108,"Auto",[[301,0]],"r"],[[4970.81,7909.71,0.409271],108,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		
		_helicopterFlyByRef = [heli_spawn_2, heli_endpoint_2,west, ["RHS_UH60M_ESSS_d"],false, [240, 360], 100, "STEALTH", true, 2, 30] call OKS_fnc_AI_HelicopterFlyBy;

		_helicopterFlyByRef = [heli_spawn_3, heli_endpoint_3,west, ["RHS_UH60M_ESSS_d"],false, [240, 360], 100, "STEALTH", true, 2, 30] call OKS_fnc_AI_HelicopterFlyBy;

		_helicopterFlyByRef = [heli_spawn_5, heli_endpoint_5,west, ["RHS_UH60M_ESSS_d"],false, [240, 360], 100, "STEALTH", true, 2, 30] call OKS_fnc_AI_HelicopterFlyBy;

	};

	case 6: {

		["1-1 Actual","west","The AAF Has Callt in a Convoy, ETA 15min coming in for The Z & NN-E Setup Defense"] spawn OKS_fnc_ChatGlobal;

		[[],[["UK3CB_AAF_O_Bell412_Armed",[8194.32,3891.28,0],332,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["commander",-1,[3]]],[[6,["AAF",1]],[7,["AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",1,"AddWinch",0,"AddRocketLaunchers",0,"AddGuns",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[351,false]]]],[[[5004.72,7911.34,0],[[0,"Loiter"],[1,"AWARE"],[2,"YELLOW"],[5,"FULL"]]]],east] call GW_Common_fnc_spawnGroup;

		[ConvoySpawn_1,ConvoyWP_1,ConvoyEnd_1,east,[2,["UK3CB_AAF_O_BTR80","UK3CB_AAF_O_BTR80"],60,50,30],[true,12],[],false,false,["hunt"],"convoystop"] spawn OKS_fnc_Convoy_Spawn;
		sleep 60;
		[ConvoySpawn_2,ConvoyWP_2,ConvoyEnd_2,east,[2,["UK3CB_AAF_O_MTLB_Cannon","UK3CB_AAF_O_MTLB_Cannon"],75,75,30],[true,10],[],false,false,["hunt"],"convoystop"] spawn OKS_fnc_Convoy_Spawn;
		sleep 60;
		[ConvoySpawn_3,ConvoyWP_3,ConvoyEnd_3,east,[4,["UK3CB_AAF_O_MAZ_543_Transport_Open","UK3CB_AAF_O_MAZ_543_Transport_Open","UK3CB_AAF_O_MAZ_543_Transport_Open","UK3CB_AAF_O_MAZ_543_Transport_Open"],50,50,30],[true,10],[],false,false,["hunt"],"convoystop"] spawn OKS_fnc_Convoy_Spawn;
		sleep 60;
		[ConvoySpawn_6,ConvoyWP_6,ConvoyEnd_6,east,[2,["UK3CB_AAF_O_BTR80","UK3CB_AAF_O_MTLB_Cannon"],65,75,30],[true,8],[],false,false,["hunt"],"convoystop"] spawn OKS_fnc_Convoy_Spawn;
		sleep 60;
		[ConvoySpawn_5,ConvoyWP_5,ConvoyEnd_5,east,[3,["UK3CB_AAF_O_MAZ_543_Transport_Open","UK3CB_AAF_O_MAZ_543_Transport_Open","UK3CB_AAF_O_MAZ_543_Transport_Open"],55,50,30],[true,10],[],false,false,["hunt"],"convoystop"] spawn OKS_fnc_Convoy_Spawn;

	};

	case 7: {

		[[[[1656.03,1787.37,0],211,[[301,0]],"ftl"],[[1658.61,1785.84,0],211,[[301,0]],"mmg"],[[1653.45,1788.9,0],211,[[301,0]],"mmg"],[[1661.2,1784.31,0],211,[[301,0]],"ar"],[[1650.87,1790.42,0],211,[[301,0]],"r"],[[1663.78,1782.79,7.62939e-06],211,[[301,0]],"r"]],[],[[[1880.05,2516.18,7.62939e-06],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1695.76,1760.22,0],211,[[301,0]],"ftl"],[[1698.34,1758.69,0],211,[[301,0]],"mmg"],[[1693.18,1761.74,0],211,[[301,0]],"mmg"],[[1700.92,1757.16,0],211,[[301,0]],"ar"],[[1690.59,1763.27,0],211,[[301,0]],"r"],[[1703.5,1755.63,7.62939e-06],211,[[301,0]],"r"]],[],[[[1996.17,2463.71,3.05176e-05],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1773.92,1721.9,0],211,[[301,0]],"ftl"],[[1776.51,1720.38,0],211,[[301,0]],"mmg"],[[1771.34,1723.43,0],211,[[301,0]],"mmg"],[[1779.09,1718.85,0],211,[[301,0]],"ar"],[[1768.76,1724.96,0],211,[[301,0]],"r"],[[1781.67,1717.32,7.62939e-06],211,[[301,0]],"r"]],[],[[[2106.33,2433.65,3.05176e-05],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1822.71,1704.96,7.62939e-06],211,[[301,0]],"ftl"],[[1825.29,1703.43,0],211,[[301,0]],"mmg"],[[1820.13,1706.48,7.62939e-06],211,[[301,0]],"mmg"],[[1827.87,1701.9,0],211,[[301,0]],"ar"],[[1817.54,1708.01,7.62939e-06],211,[[301,0]],"r"],[[1830.45,1700.37,7.62939e-06],211,[[301,0]],"r"]],[],[[[2197.14,2452.09,-1.52588e-05],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;

		[[],[["UK3CB_AAF_O_BRDM2_HQ",[1648.45,1405.55,-7.62939e-06],0,[["driver",-1,[]],["commander",-1,[0]]],[[6,["AAF",1]],[351,false]]]],[[[2126.63,2594.42,0],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;

		[[],[["UK3CB_AAF_O_Mi8AMTSh",[1725.62,1671.93,-1.52588e-05],0,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["turret",-1,[3]]],[[6,["AAF",1]],[7,["intake_hide",1,"exhaust_hide",1,"HIDE_weapon_holders",0,"bench_hide",0,"HIDE_winch",0,"HIDE_front_armor",0]],[8,["rhs_mag_b8v20a_s8kom","rhs_mag_b8v20a_s8kom","rhs_mag_b8v20a_s8df","rhs_mag_b8v20a_s8df","rhs_mag_b8v20a_s8kom","rhs_mag_b8v20a_s8kom","rhs_ASO2_CMFlare_Chaff_Magazine_x4",""]],[351,false]]]],[[[1946.58,2069.33,0],[[0,"Loiter"],[1,"AWARE"],[2,"GREEN"],[5,"LIMITED"]]]],east] call GW_Common_fnc_spawnGroup;

	};

	case 8: {

		[[[[1702.71,1777.42,0],211,[[301,0]],"ftl"],[[1705.29,1775.89,0],211,[[301,0]],"mmg"],[[1700.13,1778.95,0],211,[[301,0]],"mmg"],[[1707.87,1774.36,0],211,[[301,0]],"ar"],[[1697.55,1780.47,0],211,[[301,0]],"r"],[[1710.46,1772.84,7.62939e-06],211,[[301,0]],"r"]],[],[[[1846.77,2100.43,0],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1662.36,1803.77,0],211,[[301,0]],"ftl"],[[1664.94,1802.25,0],211,[[301,0]],"mmg"],[[1659.78,1805.3,0],211,[[301,0]],"mmg"],[[1667.53,1800.72,0],211,[[301,0]],"ar"],[[1657.2,1806.83,0],211,[[301,0]],"r"],[[1670.11,1799.19,0],211,[[301,0]],"r"]],[],[[[1751.03,2172.63,0],[[0,"SAD"],[1,"AWARE"],[2,"YELLOW"],[4,"WEDGE"],[5,"NORMAL"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1784.3,1735.8,0],211,[[301,0]],"ftl"],[[1786.88,1734.27,0],211,[[301,0]],"mmg"],[[1781.72,1737.33,0],211,[[301,0]],"mmg"],[[1789.46,1732.74,0],211,[[301,0]],"ar"],[[1779.13,1738.85,0],211,[[301,0]],"r"],[[1792.04,1731.22,7.62939e-06],211,[[301,0]],"r"]],[],[[[1988.94,2066.81,0],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[1829.47,1715.57,0],211,[[301,0]],"ftl"],[[1832.05,1714.05,0],211,[[301,0]],"mmg"],[[1826.89,1717.1,0],211,[[301,0]],"mmg"],[[1834.63,1712.52,0],211,[[301,0]],"ar"],[[1824.3,1718.63,0],211,[[301,0]],"r"],[[1837.21,1710.99,0],211,[[301,0]],"r"]],[],[[[2089.9,2027.41,0],[[0,"SAD"]]]],east] call GW_Common_fnc_spawnGroup;

		[[],[["UK3CB_AAF_O_Tigr_STS",[1637.27,1453.95,0],0,[["driver",-1,[]],["gunner",-1,[0]]],[[6,["AAF",1]],[7,["spare_hide",0]],[351,false]]]],[[[1625.81,1551.75,0],[[0,"Move"]]],[[1728.52,1746.56,3.05176e-05],[[0,"Move"]]],[[2000.7,2174.11,0],[[0,"SAD"],[1,"AWARE"],[2,"YELLOW"],[5,"NORMAL"]]]],east] call GW_Common_fnc_spawnGroup;

		[[],[["UK3CB_AAF_O_Mi_24V",[1735.24,1647.1,2.28882e-05],0,[["driver",-1,[]],["gunner",-1,[0]]],[[6,["AAF",1]],[7,["exhaust_hide",1]],[8,["rhs_mag_b8v20a_s8kom","rhs_mag_b8v20a_s8kom","rhs_mag_b8v20a_s8df","rhs_mag_b8v20a_s8df","rhs_ASO2_CMFlare_Chaff_Magazine_x4",""]],[351,false]]]],[[[1851.18,1952.7,0],[[0,"Loiter"],[1,"AWARE"],[2,"YELLOW"],[5,"LIMITED"]]]],east] call GW_Common_fnc_spawnGroup;

	};

	case 9: {

		// Military Air base - Bosquet

		[[],[["UK3CB_AAF_O_Bell412_Armed",[8064.56,10105.2,-5.72205e-06],0,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["commander",-1,[3]]],[[6,["AAF",1]],[7,["AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",1,"AddWinch",0,"AddRocketLaunchers",0,"AddGuns",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[351,false]]]],[[[8020.21,9923.54,0],[[0,"Loiter"],[1,"AWARE"],[2,"GREEN"],[5,"NORMAL"]]]],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_Bell412_Armed",[8018.43,10146.7,1.90735e-06],0,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["commander",-1,[3]]],[[6,["AAF",1]],[7,["AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",1,"AddWinch",0,"AddRocketLaunchers",0,"AddGuns",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[351,false]]]],[[[7984.56,10394.8,0],[[0,"Loiter"],[1,"AWARE"],[2,"GREEN"],[5,"LIMITED"]]]],east] call GW_Common_fnc_spawnGroup;

		sleep 5;

		[[],[["UK3CB_AAF_O_Tigr_STS",[8047.85,9644.98,-1.90735e-06],90,[["driver",-1,[]],["gunner",-1,[0]]],[[6,["AAF",1]],[7,["spare_hide",0]],[351,false]]]],[[[8160.6,9644.86,0],[[0,"Move"],[1,"AWARE"],[2,"GREEN"],[5,"NORMAL"]]],[[8157.98,9830.86,-1.90735e-06],[[0,"Move"]]],[[8167.94,9858.98,1.90735e-06],[[0,"Move"]]],[[8271.34,9985.15,3.8147e-06],[[0,"Move"]]],[[8272.82,10186.7,-1.90735e-06],[[0,"Move"]]],[[8183.3,10387.3,-5.72205e-06],[[0,"Move"]]],[[8168.01,10489.2,0],[[0,"Move"]]],[[8059.61,10479.1,0],[[0,"Move"]]],[[8071.1,10369.2,-3.8147e-06],[[0,"Move"]]],[[8075.32,10233,3.8147e-06],[[0,"Move"]]],[[8092.42,10214,-1.90735e-06],[[0,"Move"]]],[[8086.37,10034.9,-1.90735e-06],[[0,"Move"]]],[[7996.46,10032.2,0],[[0,"Move"]]],[[7996.02,9647.04,-5.72205e-06],[[0,"Move"]]],[[8158.22,9644.58,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_Tigr_STS",[8107.24,10066.3,7.62939e-06],89,[["driver",-1,[]],["gunner",-1,[0]]],[[6,["AAF",1]],[7,["spare_hide",0]],[351,false]]]],[[[8276.73,10068.3,0],[[0,"Move"],[1,"AWARE"],[2,"GREEN"],[5,"LIMITED"]]],[[8276.18,10145,0],[[0,"Move"]]],[[8109.71,10145.1,-3.8147e-06],[[0,"Move"]]],[[8109.3,10126.6,0],[[0,"Move"]]],[[8090.15,10126.9,-1.90735e-06],[[0,"Move"]]],[[8088.76,10066.1,-5.72205e-06],[[0,"Move"]]],[[8275.25,10068.2,1.90735e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;

		sleep 5;

		[[[[8234.82,10330.6,0],155,[[301,0]],"sl"],[[8237.82,10330.6,0],163,[[301,0]],"r"]],[],[[[8227.61,10324.1,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8202.48,10380.7,0],[[0,"Move"],[6,[0,3,6]]]],[[8188.86,10455.3,0],[[0,"Move"],[6,[0,3,6]]]],[[8242.95,10465.1,0],[[0,"Move"],[6,[0,3,6]]]],[[8256.39,10396.6,0],[[0,"Move"],[6,[0,3,6]]]],[[8272.05,10335.1,1.90735e-06],[[0,"Move"],[6,[0,3,6]]]],[[8227.61,10324.1,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8143.34,10436.4,0],136,[[301,0]],"ftl"],[[8146.34,10436.4,0],103,[[301,0]],"ar"]],[],[[[8158.99,10437.8,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8120.99,10434.5,0],[[0,"Move"],[6,[0,3,6]]]],[[8117.82,10470.4,0],[[0,"Move"],[6,[0,3,6]]]],[[8155.36,10474,0],[[0,"Move"],[6,[0,3,6]]]],[[8158.99,10437.8,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8037.89,10492,0],256,[[301,0]],"sl"],[[8040.89,10492,0],143,[[301,0]],"r"]],[],[[[8000.89,10491.3,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8045.83,10494.5,0],[[0,"Move"],[6,[0,3,6]]]],[[8048.06,10441.9,-3.8147e-06],[[0,"Move"],[6,[0,3,6]]]],[[8005.73,10437,0],[[0,"Move"],[6,[0,3,6]]]],[[8000.89,10491.3,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8182.17,10248.2,0],150,[[301,0]],"sl"],[[8185.17,10248.2,0],216,[[301,0]],"mat"]],[],[[[8173.91,10242.3,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8168.25,10294.1,0],[[0,"Move"],[6,[0,3,6]]]],[[8166.07,10350.6,0],[[0,"Move"],[6,[0,3,6]]]],[[8175.29,10356.6,0],[[0,"Move"],[6,[0,3,6]]]],[[8173.97,10294.9,0],[[0,"Move"],[6,[0,3,6]]]],[[8217.86,10262.8,0],[[0,"Move"],[6,[0,3,6]]]],[[8173.91,10242.3,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8167.89,10110.7,0],0,[[301,0]],"ftl"],[[8172.89,10105.7,0],0,[[301,0]],"r"]],[],[[[8153.25,10116.5,0],[[0,"Move"],[1,"AWARE"],[2,"GREEN"],[4,"COLUMN"],[5,"LIMITED"]]],[[8153.35,10134.1,0],[[0,"Move"]]],[[8177.52,10125.8,0],[[0,"Move"]]],[[8196.55,10102.4,0],[[0,"Move"]]],[[8209.34,10102.5,0],[[0,"Move"]]],[[8217.15,10111,0],[[0,"Move"]]],[[8255.14,10131.9,0],[[0,"Move"]]],[[8219.76,10111.5,0],[[0,"Move"]]],[[8209.5,10104.2,0],[[0,"Move"]]],[[8196.01,10101.2,0],[[0,"Move"]]],[[8175.92,10096.3,0],[[0,"Move"]]],[[8154.86,10115.3,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8209.38,10013.7,0],94,[[301,0]],"ftl"],[[8209.6,10016.7,0],94,[[301,0]],"r"]],[],[[[8210.52,9973.11,0],[[0,"Move"],[1,"SAFE"],[2,"GREEN"],[4,"COLUMN"],[5,"LIMITED"]]],[[8254.65,9974.66,5.72205e-06],[[0,"Move"]]],[[8254.52,9993.46,3.8147e-06],[[0,"Move"]]],[[8256.53,10000.1,-1.90735e-06],[[0,"Move"]]],[[8257.67,10015,0],[[0,"Move"]]],[[8211.13,10014.8,0],[[0,"Move"]]],[[8210.57,9973.96,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8272.4,10017.8,0],113,[[301,0]],"ftl"],[[8273.58,10020.6,0],113,[[301,0]],"mmg"]],[],[[[8287.69,10016.7,0],[[0,"Move"],[1,"SAFE"],[2,"GREEN"],[4,"COLUMN"],[5,"LIMITED"]]],[[8288.08,10047.8,0],[[0,"Move"]]],[[8312.95,10047.1,2.86102e-05],[[0,"Move"]]],[[8269.43,10048.2,3.8147e-06],[[0,"Move"]]],[[8260.29,10040.8,1.90735e-06],[[0,"Move"]]],[[8260.25,10019.8,1.90735e-06],[[0,"Move"]]],[[8212.64,10020.4,0],[[0,"Move"]]],[[8287.09,10016.7,-3.8147e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8210.04,10026.7,0],102,[[301,0]],"ftl"],[[8210.67,10029.6,0],102,[[301,1]],"ag"]],[],[[[8210.42,10046.9,0],[[0,"Move"],[1,"SAFE"],[2,"GREEN"],[4,"COLUMN"],[5,"LIMITED"]]],[[8254.77,10046.2,3.8147e-06],[[0,"Move"]]],[[8255.69,10024.1,3.8147e-06],[[0,"Move"]]],[[8210.26,10024.6,0],[[0,"Move"]]],[[8210.32,10045.7,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8139.87,10026.9,0],193,[[301,0]],"ftl"],[[8142.87,10026.9,0],96,[[301,0]],"mmg"]],[],[[[8173.04,10048.5,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8134.42,10047.1,1.90735e-06],[[0,"Move"],[6,[0,3,6]]]],[[8133.08,9996.17,0],[[0,"Move"],[6,[0,3,6]]]],[[8163.52,9988.9,0],[[0,"Move"],[6,[0,3,6]]]],[[8165.05,10029.6,0],[[0,"Move"],[6,[0,3,6]]]],[[8175.38,10029.6,0],[[0,"Move"],[6,[0,3,6]]]],[[8173.04,10048.5,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8275.44,9903.38,0],50,[[301,0]],"ftl"],[[8278.44,9903.38,0],151,[[301,0]],"ar"],[[8275.44,9906.38,0],226,[[301,0]],"g"],[[8278.44,9906.38,0],346,[[301,0]],"r"]],[],[[[8280.44,9906.04,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8296.95,9889.66,0],[[0,"Move"],[6,[0,3,6]]]],[[8240.97,9826.47,0],[[0,"Move"],[6,[0,3,6]]]],[[8196.64,9882.16,0],[[0,"Move"],[6,[0,3,6]]]],[[8247.12,9939.85,0],[[0,"Move"],[6,[0,3,6]]]],[[8280.44,9906.04,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[8193.07,10500.4,0],250,[[301,0]],"sl"],[[8196.07,10500.4,0],146,[[301,0]],"r"]],[],[[[8119.9,10515.6,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[8116.82,10611.2,0],[[0,"Move"],[6,[0,3,6]]]],[[8187.63,10583.9,0],[[0,"Move"],[6,[0,3,6]]]],[[8204.98,10511.1,0],[[0,"Move"],[6,[0,3,6]]]],[[8186.12,10500.2,0],[[0,"Move"],[6,[0,3,6]]]],[[8168.52,10518.6,0],[[0,"Move"],[6,[0,3,6]]]],[[8119.9,10515.6,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;

		sleep 5;

		[[[[8185.68,10477.2,0.788099],325,"Auto",[[301,0]],"ftl"],[[8186.92,10479.4,4.85862],257,"Auto",[[301,0]],"mmg"],[[8186.15,10475.6,4.85127],91,"Auto",[[301,0]],"r"],[[8190.03,10471.8,0.824331],261,"Auto",[[301,0]],"g"],[[8191.29,10471.5,4.89848],222,"Auto",[[301,0]],"mmg"],[[8193.37,10471.3,4.92157],304,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8190.85,10389.7,0],142,"Auto",[[301,0]],"sl"],[[8176.09,10382.7,2.77793],188,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8131.08,10459.4,0.932049],259,"Auto",[[301,0]],"ftl"],[[8131.08,10459.4,3.93848],41,"Auto",[[301,0]],"r"],[[8128.91,10461.1,3.93328],210,"Auto",[[301,0]],"mmg"],[[8136.72,10465.1,0.543043],14,"Auto",[[301,0]],"mat"],[[8130.53,10466.2,0.817888],96,"Auto",[[301,0]],"r"],[[8140.69,10451.6,0.548363],315,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8139.84,10441.7,0.954128],171,"Auto",[[301,0]],"ftl"],[[8132.71,10440.9,0.950886],323,"Auto",[[301,0]],"g"],[[8136.83,10459.5,3.89121],60,"Auto",[[301,0]],"mmg"],[[8132.71,10440.9,3.95732],211,"Auto",[[301,0]],"r"],[[8132.51,10443.9,3.95477],59,"Auto",[[301,0]],"g"],[[8131.62,10447.2,0.945],124,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8024.88,10466.3,0],233,"Auto",[[301,0]],"ftl"],[[8022.69,10471.4,4.71748],39,"Auto",[[301,0]],"mmg"],[[8021,10477.9,9.10253],154,"Auto",[[301,1]],"ag"],[[8027.7,10470.7,9.30848],255,"Auto",[[301,0]],"r"],[[8030.5,10468,9.29249],219,"Auto",[[301,0]],"ar"],[[8020.69,10467.7,9.37071],136,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8197.49,10301.4,0.436253],193,"Auto",[[301,0]],"ftl"],[[8184.28,10301.7,0.381741],48,"Auto",[[301,0]],"g"],[[8197.37,10302.4,3.84218],18,"Auto",[[301,0]],"mat"],[[8182.03,10291.4,3.71166],57,"Auto",[[301,0]],"g"],[[8187.33,10296.8,0.420963],140,"Auto",[[301,0]],"g"],[[8198.8,10308.5,0.438627],318,"Auto",[[301,0]],"r"],[[8201.67,10302.4,3.85015],275,"Auto",[[301,0]],"mat"],[[8189.76,10297.3,3.83377],311,"Auto",[[301,0]],"r"],[[8193.43,10299.4,3.77858],67,"Auto",[[301,0]],"mmg"],[[8193.08,10307.3,3.76636],355,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8203.1,10224.6,0.512428],102,"Auto",[[301,0]],"ftl"],[[8215.29,10233.7,0.51865],52,"Auto",[[301,0]],"g"],[[8210.98,10229.2,3.84468],92,"Auto",[[301,1]],"ag"],[[8226.82,10231,3.83983],77,"Auto",[[301,0]],"r"],[[8217.67,10235.3,3.86619],268,"Auto",[[301,0]],"mmg"],[[8220.28,10228.5,3.84821],48,"Auto",[[301,0]],"mat"],[[8213.77,10223.4,0.835894],66,"Auto",[[301,1]],"ag"],[[8219.12,10225.5,3.84173],266,"Auto",[[301,0]],"mmg"],[[8221.82,10226.6,0.83646],290,"Auto",[[301,0]],"r"],[[8206.5,10217.5,3.75042],165,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8144.43,10162,0.624338],151,"Auto",[[301,0]],"sl"],[[8148.54,10157.8,0.645939],291,"Auto",[[301,0]],"mat"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8161.79,10163.1,0.648817],233,"Auto",[[301,0]],"sl"],[[8157.27,10157.9,0.653997],329,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8253.24,10175.6,0.50581],18,"Auto",[[301,0]],"ftl"],[[8250.16,10166.4,0.503155],111,"Auto",[[301,0]],"r"],[[8245.28,10166.7,0.503029],236,"Auto",[[301,0]],"g"],[[8251.61,10188.3,3.85961],310,"Auto",[[301,0]],"mmg"],[[8248.08,10190,3.85814],68,"Auto",[[301,0]],"r"],[[8251.55,10191.4,0.855545],335,"Auto",[[301,0]],"ar"],[[8242.36,10186.7,3.857],314,"Auto",[[301,0]],"r"],[[8244.4,10191.7,0.744349],332,"Auto",[[301,0]],"ar"],[[8245.85,10169.5,3.83701],30,"Auto",[[301,0]],"g"],[[8242.95,10193.8,3.76134],273,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8286.05,10134.5,0.680347],192,"Auto",[[301,0]],"sl"],[[8293.73,10130.3,0.678835],197,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8226.12,10079.9,0.67638],319,"Auto",[[301,0]],"sl"],[[8217.5,10078.8,0.682333],281,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8266.79,10054.8,2.82369],163,"Auto",[[301,0]],"sl"],[[8281.53,10060.8,0],163,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8302.24,10033.7,1.03191],250,"Auto",[[301,0]],"sl"],[[8305.33,10035.9,0.93939],336,"Auto",[[301,0]],"r"],[[8307.22,10033.6,3.94712],230,"Auto",[[301,0]],"g"],[[8309.55,10034.1,0.942289],324,"Auto",[[301,0]],"ar"],[[8301.92,10037.5,0.937046],177,"Auto",[[301,0]],"g"],[[8309.39,10031.2,3.9486],37,"Auto",[[301,0]],"g"],[[8301.8,10026,0.944735],12,"Auto",[[301,0]],"r"],[[8301.92,10037.5,3.94348],296,"Auto",[[301,0]],"mmg"],[[8308.98,10037.5,3.94833],127,"Auto",[[301,0]],"mmg"],[[8308.95,10025.5,0.944342],75,"Auto",[[301,0]],"mmg"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8234.95,10030.5,0.540726],339,"Auto",[[301,0]],"sl"],[[8241.28,10038,3.94865],334,"Auto",[[301,0]],"g"],[[8243.91,10038.4,3.94865],308,"Auto",[[301,0]],"mmg"],[[8237.36,10038.3,0.942215],78,"Auto",[[301,1]],"ag"],[[8243.64,10037.7,7.82444],262,"Auto",[[301,0]],"ar"],[[8250.12,10040.3,3.94874],44,"Auto",[[301,1]],"ag"],[[8225.58,10032,0],62,"Auto",[[301,1]],"ag"],[[8231.55,10030.9,3.88721],47,"Auto",[[301,0]],"ar"],[[8243.62,10031.2,0.942215],175,"Auto",[[301,0]],"r"],[[8249.05,10034.7,3.94865],253,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8303.8,9997.14,0.781965],55,"Auto",[[301,0]],"ftl"],[[8301.76,9998.61,4.84046],20,"Auto",[[301,0]],"g"],[[8305.41,9997.44,4.84233],349,"Auto",[[301,0]],"g"],[[8309.64,10000.9,0.777393],229,"Auto",[[301,0]],"r"],[[8310.1,10002.1,4.83823],45,"Auto",[[301,0]],"r"],[[8310.51,10004.2,4.83823],120,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8241.17,10008.6,0.939259],208,"Auto",[[301,0]],"sl"],[[8239.44,10010.8,3.94411],194,"Auto",[[301,0]],"ar"],[[8242.13,10008.3,3.94626],310,"Auto",[[301,0]],"mmg"],[[8228.94,10001.8,0.543423],344,"Auto",[[301,1]],"ag"],[[8233.83,10006.9,0.940592],271,"Auto",[[301,0]],"mat"],[[8232.49,10009,0.938938],80,"Auto",[[301,0]],"mat"],[[8240.81,10001.4,0.944986],294,"Auto",[[301,0]],"r"],[[8235.79,10000.4,0.544252],231,"Auto",[[301,0]],"r"],[[8250.44,10002,3.89184],27,"Auto",[[301,1]],"ag"],[[8232.83,10003.7,3.94963],80,"Auto",[[301,0]],"mat"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8261.02,9996.25,2.77868],162,"Auto",[[301,0]],"sl"],[[8287.91,9993.19,0],162,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8228.11,9951.16,0.190819],72,"Auto",[[301,0]],"ftl"],[[8232.85,9950.3,0.212608],149,"Auto",[[301,0]],"mat"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8203.74,9961.85,0.770685],66,"Auto",[[301,0]],"ftl"],[[8205.81,9960.43,4.81841],240,"Auto",[[301,1]],"ag"],[[8202.14,9961.51,4.82676],271,"Auto",[[301,0]],"mmg"],[[8197.98,9957.97,0.749092],82,"Auto",[[301,0]],"r"],[[8197.55,9956.74,4.80304],76,"Auto",[[301,0]],"r"],[[8197.19,9954.69,4.79156],339,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8174.67,10001.1,0.932455],159,"Auto",[[301,0]],"ftl"],[[8173.36,10006.8,2.43982],264,"Auto",[[301,0]],"g"],[[8171.63,9998.86,0.84354],221,"Auto",[[301,0]],"g"],[[8167.88,10006.2,0.849035],152,"Auto",[[301,0]],"r"],[[8174.92,10008.8,0.838718],157,"Auto",[[301,0]],"mmg"],[[8177.02,10000.6,3.84208],309,"Auto",[[301,1]],"ag"],[[8175.09,9997.36,0.838476],274,"Auto",[[301,0]],"r"],[[8174.93,10008.8,3.84515],145,"Auto",[[301,0]],"ar"],[[8175.09,9997.36,3.84491],200,"Auto",[[301,0]],"mmg"],[[8168.3,9996.42,0.848413],43,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8149.89,9976.21,0.842655],50,"Auto",[[301,0]],"ftl"],[[8153.62,9976.27,0.837456],54,"Auto",[[301,0]],"mat"],[[8150.14,9983.37,0.836586],304,"Auto",[[301,0]],"r"],[[8153.62,9976.27,3.84389],246,"Auto",[[301,0]],"g"],[[8153.72,9983.48,0.831549],296,"Auto",[[301,0]],"r"],[[8153.72,9983.48,3.83798],73,"Auto",[[301,0]],"g"],[[8142.83,9981.59,0.847174],355,"Auto",[[301,1]],"ag"],[[8144.54,9974.04,3.8464],287,"Auto",[[301,0]],"r"],[[8142.2,9976.35,0.936213],324,"Auto",[[301,0]],"ar"],[[8144.4,9983.59,3.85078],244,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8098.4,10002.9,0.746273],201,"Auto",[[301,0]],"sl"],[[8096.98,10000.8,4.79426],301,"Auto",[[301,0]],"mat"],[[8098.07,10004.5,4.79919],100,"Auto",[[301,0]],"ar"],[[8094.53,10008.7,0.66424],180,"Auto",[[301,0]],"r"],[[8093.3,10009.1,4.70016],139,"Auto",[[301,0]],"mat"],[[8091.25,10009.5,4.65886],347,"Auto",[[301,0]],"ar"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8098.96,9965.18,0.790796],235,"Auto",[[301,0]],"ftl"],[[8097.49,9963.14,4.83054],279,"Auto",[[301,0]],"mat"],[[8098.66,9966.79,4.86131],311,"Auto",[[301,0]],"ar"],[[8095.21,9971.02,0.808863],274,"Auto",[[301,0]],"mmg"],[[8093.99,9971.49,4.86522],87,"Auto",[[301,0]],"mat"],[[8091.95,9971.89,4.85507],73,"Auto",[[301,0]],"g"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8066.32,9836.08,1.02156],228,"Auto",[[301,0]],"sl"],[[8068.13,9838.1,4.05745],188,"Auto",[[301,0]],"r"],[[8063.7,9835.76,3.99152],42,"Auto",[[301,0]],"mat"],[[8072.54,9836.08,4.11258],115,"Auto",[[301,0]],"r"],[[8072.54,9838.02,4.11719],82,"Auto",[[301,0]],"mmg"],[[8069.74,9828.84,1.05068],225,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[8170.72,9852.66,0],318,"Auto",[[301,0]],"ftl"],[[8153.58,9857.11,2.78727],161,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;

		[[],[["UK3CB_AAF_O_PKM_High",[8112.33,9986.94,2.8102],42,[["gunner",-1,[0]]],[[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_PKM_High",[8112.05,9973.63,2.78408],81,[["gunner",-1,[0]]],[[351,false]]]],[],east] call GW_Common_fnc_spawnGroup;

		// Searchlight's

		[searchlight_2, east] spawn OKS_fnc_SearchLight;
		[searchlight_3, east] spawn OKS_fnc_SearchLight;
		[searchlight_4, east] spawn OKS_fnc_SearchLight;

		// VLS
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

		0 spawn { sleep 5;
 		for "_i" from 1 to (random [5, 6, 8]) do {
  		_randomTarget = selectRandom [Target_5, Target_6, Target_7];
		
 		west reportRemoteTarget [_randomTarget, 5000];
 		VLS_2 confirmSensorTarget [west, true];
  		VLS_2 fireAtTarget [_randomTarget, weapons (vehicle VLS_1) select 0];

  		sleep random [30, 35, 40];
 };
};

	};

	case 10: {	
	};

	case 11: {
	};

	case 12: {
	};

	case 13: {
	};

	case 14: {

		// Gun Range
		
		[[[[7276.29,10507.7,0],135,"Auto",[[301,0]],"ftl"],[[7280.94,10469.5,0.0499992],222,"Down",[[301,0]],"r"],[[7340.29,10486.6,0],135,"Auto",[[301,0]],"r"],[[7271.56,10477.3,0.0496941],224,"Down",[[301,1]],"ag"],[[7343.68,10484.7,0],135,"Auto",[[301,0]],"r"],[[7261.53,10486,0.0496941],225,"Down",[[301,0]],"mat"],[[7301.06,10452.9,0.0507545],223,"Down",[[301,0]],"r"],[[7252.47,10494.1,0.0496941],223,"Down",[[301,0]],"g"],[[7289.81,10461.9,0.0489998],223,"Down",[[301,0]],"g"],[[7241.87,10503.4,0.0519981],218,"Down",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[7217.39,10540.4,1.06923],276,"Auto",[[301,0]],"sl"],[[7212.01,10536.4,1.12147],114,"Auto",[[301,0]],"r"],[[7210.26,10542.1,0.543053],0,"Auto",[[301,1]],"ag"],[[7210.63,10542.2,3.12413],185,"Auto",[[301,0]],"r"],[[7220.84,10535.2,1.4474],277,"Auto",[[301,0]],"mmg"],[[7213.67,10532.3,1.25048],319,"Auto",[[301,1]],"ag"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[7230.26,10561.4,12.65],97,"Auto",[[301,0]],"sl"],[[7234.93,10551.1,12.6708],350,"Auto",[[301,0]],"mat"],[[7238.67,10551.1,13.1452],297,"Auto",[[301,0]],"r"],[[7237.74,10556.8,15.6297],326,"Auto",[[301,0]],"g"],[[7230.54,10562.5,15.5134],153,"Auto",[[301,0]],"mat"],[[7237.53,10560.8,18.2552],109,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;

		[[[[7204.79,10557.4,0],9,[[301,0]],"ftl"],[[7201.82,10557.9,0],9,[[301,1]],"ag"]],[],[[[7205.19,10568.5,0],[[0,"Move"],[1,"AWARE"],[2,"GREEN"],[4,"COLUMN"],[5,"LIMITED"]]],[[7246.32,10564.7,4.57764e-05],[[0,"Move"]]],[[7242.99,10522.9,-4.57764e-05],[[0,"Move"]]],[[7202.69,10526,-8.7738e-05],[[0,"Move"]]],[[7205.07,10567.7,3.8147e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[],[["UK3CB_AAF_O_T72BC",[7356.39,10729.4,-4.3869e-05],222,[["driver",-1,[]],["gunner",-1,[0]],["commander",-1,[0,0]]],[[6,["AAF",1]],[7,["hide_com_shield",0,"hide_sideskirts",0]],[351,false]]]],[[[7342.81,10713,0],[[0,"Move"],[1,"AWARE"],[2,"GREEN"],[5,"NORMAL"]]],[[7301.06,10660.8,3.8147e-06],[[0,"Move"]]],[[7264.38,10588,-3.8147e-05],[[0,"Move"]]],[[7248.69,10516.8,3.8147e-06],[[0,"Move"]]],[[7332.9,10441.1,0],[[0,"Move"]]],[[7361.1,10441.5,0],[[0,"Move"]]],[[7382.39,10487,7.24792e-05],[[0,"Move"]]],[[7409.53,10513.2,1.52588e-05],[[0,"Move"]]],[[7496.7,10519.6,5.72205e-06],[[0,"Move"]]],[[7613.34,10514.2,-3.05176e-05],[[0,"Move"]]],[[7700.6,10507,2.09808e-05],[[0,"Move"]]],[[7712.73,10540.4,1.71661e-05],[[0,"Move"]]],[[7684.54,10565.6,-1.71661e-05],[[0,"Move"]]],[[7679.28,10582.3,1.90735e-06],[[0,"Move"]]],[[7689.69,10603.2,0],[[0,"Move"]]],[[7683.11,10632.5,-1.90735e-06],[[0,"Move"]]],[[7670.96,10647.6,9.53674e-06],[[0,"Move"]]],[[7669.55,10665.1,0],[[0,"Move"]]],[[7660.08,10678.5,0],[[0,"Move"]]],[[7634.81,10706.1,0],[[0,"Move"]]],[[7571.05,10675.5,3.05176e-05],[[0,"Move"]]],[[7586.03,10653.7,-5.53131e-05],[[0,"Move"]]],[[7544.18,10626.9,0],[[0,"Move"]]],[[7495.42,10621.6,0],[[0,"Move"]]],[[7401.86,10677.6,-1.14441e-05],[[0,"Move"]]],[[7344.46,10712,9.53674e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[7327.02,10368.8,0],79,[[301,0]],"ftl"],[[7330.02,10368.8,0],135,[[301,0]],"r"]],[],[[[7341.15,10416.2,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[7324,10323.1,3.8147e-06],[[0,"Move"],[6,[0,3,6]]]],[[7298.38,10323.6,0],[[0,"Move"],[6,[0,3,6]]]],[[7289.81,10380.9,0],[[0,"Move"],[6,[0,3,6]]]],[[7262.72,10391.2,0],[[0,"Move"],[6,[0,3,6]]]],[[7310.14,10441,0],[[0,"Move"],[6,[0,3,6]]]],[[7341.15,10416.2,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[7200.54,10633.4,0],57,[[301,0]],"sl"],[[7203.54,10633.4,0],304,[[301,0]],"mat"]],[],[[[7279.97,10645.7,3.8147e-06],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[7262.35,10608.1,0],[[0,"Move"],[6,[0,3,6]]]],[[7208.54,10596.5,0],[[0,"Move"],[6,[0,3,6]]]],[[7077.18,10478.3,0],[[0,"Move"],[6,[0,3,6]]]],[[7106.89,10513.4,0],[[0,"Move"],[6,[0,3,6]]]],[[7171.26,10568.5,0],[[0,"Move"],[6,[0,3,6]]]],[[7279.97,10645.7,3.8147e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;

		// Maintenance

		[[],[["UK3CB_AAF_O_Bell412_Armed",[7562.3,10496.4,0],0,[["driver",-1,[]],["turret",-1,[0]],["turret",-1,[1]],["turret",-1,[2]],["commander",-1,[3]]],[[6,["AAF",1]],[7,["AddCargohook",0,"AddCargoHook_cover",1,"AddFlareLauncher",0,"AddNoseradar",1,"AddWinch",0,"AddRocketLaunchers",0,"AddGuns",0,"DoorL2_Hide",0,"DoorR2_Hide",0,"RotorCover_Hide",0]],[351,false]]]],[[[7495.72,10581.5,0],[[0,"Loiter"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[7409.71,10710.4,0],45,[[301,0]],"sl"],[[7412.71,10710.4,0],182,[[301,0]],"r"],[[7415.71,10710.4,0],40,[[301,0]],"r"],[[7409.71,10713.4,0],39,[[301,0]],"mmg"],[[7412.71,10713.4,0],160,[[301,0]],"r"],[[7415.71,10713.4,0],255,[[301,1]],"ag"]],[],[[[7482.11,10748,1.90735e-06],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[7540.29,10721.2,0],[[0,"Move"],[6,[0,3,6]]]],[[7532.98,10653.7,0],[[0,"Move"],[6,[0,3,6]]]],[[7502.81,10644.3,0],[[0,"Move"],[6,[0,3,6]]]],[[7369.34,10719.2,1.90735e-06],[[0,"Move"],[6,[0,3,6]]]],[[7410.04,10733.6,0],[[0,"Move"],[6,[0,3,6]]]],[[7482.11,10748,1.90735e-06],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[7453.1,10563,0],109,[[301,0]],"sl"],[[7456.1,10563,0],7,[[301,0]],"r"]],[],[[[7487.83,10561.6,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[7487.28,10541.9,1.90735e-06],[[0,"Move"],[6,[0,3,6]]]],[[7496.96,10533.2,0],[[0,"Move"],[6,[0,3,6]]]],[[7495.85,10522.6,0],[[0,"Move"],[6,[0,3,6]]]],[[7444.11,10525.4,0],[[0,"Move"],[6,[0,3,6]]]],[[7445.6,10563.3,0],[[0,"Move"],[6,[0,3,6]]]],[[7487.83,10561.6,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;
		[[[[7525.68,10596.7,0],10,[[301,0]],"ftl"],[[7528.68,10596.7,0],110,[[301,0]],"mat"],[[7531.68,10596.7,0],270,[[301,0]],"ar"],[[7525.68,10599.7,0],311,[[301,1]],"ag"],[[7528.68,10599.7,0],239,[[301,0]],"r"],[[7531.68,10599.7,0],15,[[301,0]],"r"]],[],[[[7530.54,10592,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[7530.62,10559.2,0],[[0,"Move"],[6,[0,3,6]]]],[[7565.7,10539.8,0],[[0,"Move"],[6,[0,3,6]]]],[[7504.11,10538.1,0],[[0,"Move"],[6,[0,3,6]]]],[[7505.94,10594.3,0],[[0,"Move"],[6,[0,3,6]]]],[[7554.35,10603,0],[[0,"Move"],[6,[0,3,6]]]],[[7530.54,10592,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;

		[[[[7511.11,10552.5,0.94216],87,"Auto",[[301,0]],"ftl"],[[7511.11,10552.5,3.94859],201,"Auto",[[301,0]],"r"],[[7511.19,10556.2,3.94859],155,"Auto",[[301,0]],"mat"],[[7511.11,10549.5,3.94859],20,"Auto",[[301,0]],"r"],[[7518.39,10555.8,0.94216],123,"Auto",[[301,0]],"g"],[[7518.26,10549,0.835289],132,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;
		[[[[7514.87,10569.8,0.94216],128,"Auto",[[301,0]],"ftl"],[[7510.94,10567.9,3.88707],20,"Auto",[[301,1]],"ag"],[[7511.45,10571.4,3.94859],116,"Auto",[[301,0]],"mat"],[[7511.45,10574.4,0.94216],195,"Auto",[[301,0]],"r"],[[7516.74,10567.5,3.94859],140,"Auto",[[301,0]],"mmg"],[[7511.45,10574.4,3.94859],173,"Auto",[[301,0]],"r"]],[],[],east] call GW_Common_fnc_spawnGroup;

		// Town

		[[[[7697.26,10677.9,0],278,[[301,0]],"ftl"],[[7700.26,10677.9,0],113,[[301,0]],"g"],[[7703.26,10677.9,0],284,[[301,0]],"r"],[[7697.26,10680.9,0],139,[[301,0]],"r"],[[7700.26,10680.9,0],173,[[301,0]],"g"],[[7703.26,10680.9,0],227,[[301,0]],"mat"]],[],[[[7638.5,10712.4,0],[[0,"Move"],[1,"SAFE"],[4,"FILE"],[5,"LIMITED"],[6,[0,3,6]]]],[[7682.9,10757,0],[[0,"Move"],[6,[0,3,6]]]],[[7715.33,10717.7,0],[[0,"Move"],[6,[0,3,6]]]],[[7692.39,10621.9,0],[[0,"Move"],[6,[0,3,6]]]],[[7609.52,10641.4,1.90735e-06],[[0,"Move"],[6,[0,3,6]]]],[[7585.6,10684.4,0],[[0,"Move"],[6,[0,3,6]]]],[[7638.5,10712.4,0],[[0,"Cycle"]]]],east] call GW_Common_fnc_spawnGroup;

	};

	case 15: {

		["1-1 Actual","west/1-1 Actual ","Airstrike on airstrip coming in ETA 12sic"] spawn OKS_fnc_ChatGlobal;
		
		[getPos jetspawn_1, jetstrike_1, getPos jetexit_1, "USAF_A10", west, 150, "CLUSTER"] spawn OKS_fnc_AirStrike;

		sleep 20;

		[getPos jetspawn_2, jetstrike_2, getPos jetexit_2, "USAF_A10", west, 150, "CLUSTER"] spawn OKS_fnc_AirStrike;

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