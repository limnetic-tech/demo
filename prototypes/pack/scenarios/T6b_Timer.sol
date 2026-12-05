// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter} from "../contracts/Adapters.sol";
import {Recorder,NotFounder,TooEarly,NoNotice} from "../contracts/Recorder.sol";
contract T6b_Timer is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;uint256 start;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(61,100000e6);start=m.realAssets();yes("T6b_initial",start>999e6);}
 function step2() external {writeF(s,r,40000e6);p.c.protect();yes("T6b_not_yet",!r.out());}
 function step3() external {mark(s,40000e6);p.c.protect();yes("T6b_3599",!r.out()&&m.realAssets()>=start);}
 function step4() external {mark(s,40000e6);p.c.protect();yes("T6b_3600",r.out());yes("T6b_all_out",m.realAssets()<=1);}
}
