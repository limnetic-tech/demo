// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter} from "../contracts/Adapters.sol";
import {Recorder,NotFounder,TooEarly,NoNotice} from "../contracts/Recorder.sol";
contract T6_Signal is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;uint256 start;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(6,100000e6);start=m.realAssets();yes("T6_holding",start>999e6);cmp("T6_median",r.median(),100000e6);}
 function step2() external {writeF(s,r,40000e6);p.c.protect();yes("T6_one_low",!r.out()&&m.realAssets()>=start);}
 function step3() external {uint256 before_=r.lowAt();writeF(s,r,50000e6-1);cmp("T6_below_no_reset",r.lowAt(),before_);p.c.protect();yes("T6_299s_no_exit",!r.out()&&m.realAssets()>=start);}
 function step4() external {writeF(s,r,50000e6+1);cmp("T6_honest_reset",r.lowAt(),0);}
 function step5() external {writeF(s,r,50000e6-1);p.c.protect();yes("T6_after_reset_no_exit",!r.out()&&m.realAssets()>=start);}
 function step6() external {writeF(s,r,50000e6-1);yes("T6_confirmed",r.out());yes("T6_no_role",!p.v.isAllocator(address(stranger)));(bool ok,)=stranger.exec(address(p.c),abi.encodeCall(p.c.protect,()));yes("T6_anyone_protect",ok);yes("T6_all_out",m.realAssets()<=1);yes("T6_idle",USDG.balanceOf(address(p.v))>=start-1);}
}
