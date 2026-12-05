// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
contract T6f_Sparse is Scenario {
 ReadingDouble s;ReadingDouble t;RecorderFixture r;RecorderFixture q;uint256 first;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();s=rb.source(address(this));t=rb.source(address(this));r=rb.recorder(address(s),address(founder1),address(founder2),address(this));q=rb.recorder(address(t),address(founder1),address(founder2),address(this));mark(s,60000e6);mark(t,60000e6);r.seedMixed(60000e6,140000e6);q.seedMixed(60000e6,140000e6);first=block.timestamp;cmp("T6f_initial_160",r.median(),100000e6);cmp("T6f_initial_159",q.median(),100000e6);}
 function step2() external {writeF(s,r,60000e6);cmp("T6f_160_count",r.count(),160);cmp("T6f_160_median",r.median(),60000e6);cmp("T6f_160_time",r.medianAt(),block.timestamp);yes("T6f_160_add",r.canAdd());}
 function step3() external {writeF(t,q,60000e6);cmp("T6f_159_count",q.count(),159);cmp("T6f_159_median",q.median(),100000e6);cmp("T6f_159_time",q.medianAt(),first);yes("T6f_159_no_add",!q.canAdd());}
}
