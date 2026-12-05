// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
contract T6h_Boundary is Scenario {
 ReadingDouble s;RecorderFixture r;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(s,r)=makeRecorder(90000e6);yes("T6h_initial_add",r.canAdd());}
 function step2() external {yes("T6h_fresh_3599",r.canAdd());}
 function step3() external {yes("T6h_stale_3600",!r.canAdd());writeF(s,r,40000e6);}
 function step4() external {writeF(s,r,40000e6);yes("T6h_out",r.out());cmp("T6h_bar",r.barMedian(),90000e6);}
 function step5() external {writeF(s,r,60000e6+1);cmp("T6h_one_above",r.recovery(),1);}
 function step6() external {writeF(s,r,60000e6);cmp("T6h_exact_two_thirds",r.recovery(),0);yes("T6h_exact_still_out",r.out());}
 function step7() external {writeF(s,r,60000e6-1);cmp("T6h_one_below",r.recovery(),0);}
 function step8() external {writeF(s,r,60000e6+1);cmp("T6h_above_restarts",r.recovery(),1);}
}
