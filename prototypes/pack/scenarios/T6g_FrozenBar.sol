// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,EntryBlocked} from "../contracts/Adapters.sol";
contract T6g_FrozenBar is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(64,100000e6);writeF(s,r,40000e6);}
 function step2() external {writeF(s,r,40000e6);p.c.protect();yes("T6g_exit",r.out()&&m.realAssets()<=1);cmp("T6g_initial_bar",r.barMedian(),100000e6);}
 function step3() external {r.priorWindow(60000e6);writeF(s,r,50000e6);cmp("T6g_fallen_median",r.median(),60000e6);cmp("T6g_frozen_bar",r.barMedian(),100000e6);}
 function step4() external {writeF(s,r,50000e6);}
 function step5() external {writeF(s,r,50000e6);}
 function step6() external {writeF(s,r,50000e6);}
 function step7() external {writeF(s,r,50000e6);}
 function step8() external {writeF(s,r,50000e6);}
 function step9() external {writeF(s,r,50000e6);}
 function step10() external {writeF(s,r,50000e6);}
 function step11() external {writeF(s,r,50000e6);}
 function step12() external {writeF(s,r,50000e6);}
 function step13() external {writeF(s,r,50000e6);}
 function step14() external {writeF(s,r,50000e6);}
 function step15() external {writeF(s,r,50000e6);}
 function step16() external {writeF(s,r,50000e6);}
 function step17() external {writeF(s,r,50000e6);}
 function step18() external {writeF(s,r,50000e6);}
 function step19() external {writeF(s,r,50000e6);}
 function step20() external {writeF(s,r,50000e6);}
 function step21() external {writeF(s,r,50000e6);}
 function step22() external {writeF(s,r,50000e6);}
 function step23() external {writeF(s,r,50000e6);}
 function step24() external {writeF(s,r,50000e6);}
 function step25() external {writeF(s,r,50000e6);}
 function step26() external {writeF(s,r,50000e6);cmp("T6g_final_bar",r.barMedian(),100000e6);cmp("T6g_recovery_zero",r.recovery(),0);yes("T6g_stays_out",r.out()&&m.realAssets()<=1);(bool ok,bytes memory ret)=stranger.exec(address(p.c),abi.encodeCall(p.c.add,(500e6)));refused("T6g_no_money_back",ok,ret,EntryBlocked.selector);}
}
