// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,EntryBlocked} from "../contracts/Adapters.sol";
import {Recorder,NotFounder,TooEarly,NoNotice} from "../contracts/Recorder.sol";
contract T6c_Gap is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(62,100000e6);yes("T6c_initial",m.realAssets()>999e6);}
 function step2() external {writeF(s,r,100000e6+1);}
 function step3() external {mark(s,100000e6+1);p.c.protect();yes("T6c_above_gap_no_exit",!r.out());yes("T6c_above_gap_held",m.realAssets()>999e6);}
 function step4() external {writeF(s,r,80000e6);yes("T6c_under_median",!r.out());}
 function step5() external {mark(s,80000e6);p.c.protect();yes("T6c_before_gap",!r.out());yes("T6c_no_new",!r.canAdd());(bool ok,bytes memory ret)=stranger.exec(address(p.c),abi.encodeCall(p.c.add,(1e6)));refused("T6c_stale_add_refused",ok,ret,EntryBlocked.selector);}
 function step6() external {mark(s,80000e6);p.c.protect();yes("T6c_gap_confirmed",r.out());yes("T6c_all_out",m.realAssets()<=1);}
}
