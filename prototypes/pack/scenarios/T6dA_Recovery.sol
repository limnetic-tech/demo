// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter} from "../contracts/Adapters.sol";
import {Recorder,NotFounder,TooEarly,NoNotice} from "../contracts/Recorder.sol";
contract T6dA_Recovery is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(63,100000e6);yes("T6d_initial",m.realAssets()>999e6);writeF(s,r,40000e6);}
 function step2() external {writeF(s,r,40000e6);p.c.protect();yes("T6d_out",r.out()&&m.realAssets()<=1);cmp("T6d_bar",r.barMedian(),100000e6);}
 function step3() external {writeF(s,r,80000e6);}
 function step4() external {writeF(s,r,80000e6);}
 function step5() external {writeF(s,r,80000e6);}
 function step6() external {writeF(s,r,80000e6);}
 function step7() external {writeF(s,r,80000e6);}
 function step8() external {writeF(s,r,80000e6);}
 function step9() external {writeF(s,r,80000e6);}
 function step10() external {writeF(s,r,80000e6);}
 function step11() external {writeF(s,r,80000e6);}
 function step12() external {writeF(s,r,80000e6);}
 function step13() external {writeF(s,r,80000e6);}
 function step14() external {writeF(s,r,80000e6);}
 function step15() external {writeF(s,r,80000e6);}
 function step16() external {writeF(s,r,80000e6);}
 function step17() external {writeF(s,r,80000e6);}
 function step18() external {writeF(s,r,80000e6);}
 function step19() external {writeF(s,r,80000e6);}
 function step20() external {writeF(s,r,80000e6);}
 function step21() external {writeF(s,r,80000e6);}
 function step22() external {writeF(s,r,80000e6);}
 function step23() external {writeF(s,r,80000e6);}
 function step24() external {writeF(s,r,80000e6);}
 function step25() external {writeF(s,r,80000e6);cmp("T6d_23",r.recovery(),23);yes("T6d_not_back",r.out());}
 function step26() external {writeF(s,r,80000e6);cmp("T6d_gap_restart",r.recovery(),1);yes("T6d_gap_out",r.out());}
 function step27() external {writeF(s,r,60000e6);cmp("T6d_reset",r.recovery(),0);cmp("T6d_bar_fixed",r.barMedian(),100000e6);}
}
