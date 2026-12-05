// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,EntryBlocked} from "../contracts/Adapters.sol";
import {Addresses} from "../interfaces/Addresses.sol";
contract T6j_PartialSignal is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(66,100000e6);yes("T6j_initial",m.realAssets()>999e6);}
 function step2() external {writeF(s,r,80000e6);s.set(0,0,1);yes("T6j_not_out_yet",!r.out());}
 // U: the harness fixes main idle to USD 400 and the market token balance to zero here.
 function step3() external {cmp("T6j_main_cash_fixture",USDG.balanceOf(Addresses.MAIN_VAULT),400e6);cmp("T6j_market_dry_fixture",USDG.balanceOf(Addresses.MORPHO),0);uint256 idle=USDG.balanceOf(address(p.v));uint256 h=m.realAssets();(bool ok,)=stranger.exec(address(p.c),abi.encodeCall(p.c.protect,()));yes("T6j_partial_call",ok);yes("T6j_out_by_gap",r.out());cmp("T6j_partial_paid",USDG.balanceOf(address(p.v))-idle,400e6);uint256 left=m.realAssets();yes("T6j_partial_holding",left>0&&left+400e6+2>=h&&left+400e6<=h+2);yes("T6j_unresolved",p.c.exitUnresolved()&&m.capUnresolved());}
 function step4() external {uint256 idle=USDG.balanceOf(address(p.v));uint256 h=m.realAssets();(bool ok,)=keeper.exec(address(p.c),abi.encodeCall(p.c.protect,()));yes("T6j_dry_retry",ok);cmp("T6j_dry_no_cash",USDG.balanceOf(address(p.v)),idle);yes("T6j_dry_unresolved",p.c.exitUnresolved()&&m.realAssets()>0);bytes memory ret;(ok,ret)=stranger.exec(address(p.c),abi.encodeCall(p.c.add,(1e6)));refused("T6j_no_add",ok,ret,EntryBlocked.selector);yes("T6j_no_new_holding",m.realAssets()<=h+1&&!m.entryAllowed(1e6));
  funds(b,p.v,100e6);uint256 shares=m.main().balanceOf(address(m));(ok,)=dep(b,p.v,100e6,address(b));yes("T6j_deposit_to_idle",ok);cmp("T6j_deposit_idle_credit",USDG.balanceOf(address(p.v)),idle+100e6);cmp("T6j_no_new_main_shares",m.main().balanceOf(address(m)),shares);}
 // U: main idle is restored to USD 2,000; the F source is STILL unreadable.
 function step5() external {uint256 idle=USDG.balanceOf(address(p.v));uint256 h=m.realAssets();(bool ok,)=keeper.exec(address(p.c),abi.encodeCall(p.c.protect,()));yes("T6j_retry_anyone",ok);yes("T6j_rest_paid",m.realAssets()<=1&&USDG.balanceOf(address(p.v))-idle+1>=h);yes("T6j_resolved",!p.c.exitUnresolved()&&r.out());}
}
