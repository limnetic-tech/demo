// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,EntryBlocked} from "../contracts/Adapters.sol";
contract T6i_FailedSignal is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(65,100000e6);yes("T6i_initial",m.realAssets()>999e6);}
 function step2() external {writeF(s,r,80000e6);s.set(0,0,1);yes("T6i_not_out_yet",!r.out());}
 function step3() external {uint256 idle=USDG.balanceOf(address(p.v));uint256 h=m.realAssets();(bool ok,)=stranger.exec(address(p.c),abi.encodeCall(p.c.protect,()));yes("T6i_anyone_protect",ok);yes("T6i_out_by_gap",r.out());yes("T6i_F_unread",m.F()==0&&!m.entryAllowed(1));yes("T6i_all_paid",m.realAssets()<=1&&USDG.balanceOf(address(p.v))-idle+1>=h);yes("T6i_resolved",!p.c.exitUnresolved());}
}
