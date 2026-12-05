// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {Addresses} from "../interfaces/Addresses.sol";
import {ReadingDouble,RecorderFixture,MainMarkDouble,MainMarkBuilder} from "../contracts/Doubles.sol";
contract T2b_FailedPayout is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainMarkDouble m;MainMarkBuilder immutable mb;uint256 started;uint256 good;
 constructor(address x,address y,address z) Scenario(x,y){mb=MainMarkBuilder(z);}
 function step1() external {
  actors();p=create(21,RATE);(s,r)=makeRecorder(100000e6);m=mb.main(address(p.v),address(s),address(r),address(this));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));p.c.setInitial(RATE,address(m));p.g.finish();lock(p,address(m),address(r));seed(p);funds(a,p.v,1000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T2b_enter",ok);started=m.goodAt();good=m.lastGood();yes("T2b_cache",m.hasGood()&&good>=1999e6);cmp("T2b_idle_empty",USDG.balanceOf(address(p.v)),0);
 }
 function step2() external {
  m.setUnread(true);(bool valid,,)=m.live();yes("T2b_read_fails",!valid);cmp("T2b_fallback",m.realAssets(),good);uint256 cash=USDG.balanceOf(address(a));uint256 shares=Vault(Addresses.MAIN_VAULT).balanceOf(address(m));(bool ok,)=wd(a,p.v,100e6);yes("T2b_failed_mark_payout",ok);cmp("T2b_paid",USDG.balanceOf(address(a))-cash,100e6);yes("T2b_holding_sold",Vault(Addresses.MAIN_VAULT).balanceOf(address(m))<shares);cmp("T2b_cache_debited",m.lastGood(),good-100e6);cmp("T2b_paid_age_unchanged",m.goodAt(),started);cmp("T2b_elapsed_age",m.age(),block.timestamp-started);
 }
}
