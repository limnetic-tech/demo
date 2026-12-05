// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,TestHoldingAdapter,OrdinaryCash} from "../contracts/Adapters.sol";
contract T3d_FailedF is Scenario {
 Parts p;ReadingDouble s;ReadingDouble markSource;RecorderFixture r;MainAdapter m;TestHoldingAdapter h;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(33,RATE);(s,r)=makeRecorder(4000e6);m=ab.main(address(p.v),address(s),address(r));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));(markSource,h)=hold(p);p.c.setInitial(RATE,address(m));p.g.finish();seed(p);funds(a,p.v,1000e6);funds(b,p.v,2000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3d_a",ok);(ok,)=dep(b,p.v,2000e6,address(b));yes("T3d_b",ok);cmp("T3d_idle_before",USDG.balanceOf(address(p.v)),2000e6);put(p,markSource,h,2000e6);lock(p,address(m),address(r));cmp("T3d_idle_empty",USDG.balanceOf(address(p.v)),0);yes("T3d_main_cash",m.drawable()>100e6);}
 function step2() external {
  s.set(0,0,1);mark(markSource,2000e6);(bool readOk,)=m.cashReading();yes("T3d_F_failed",!readOk);yes("T3d_no_add",!m.entryAllowed(1e6));
  uint256 cash=USDG.balanceOf(address(b));uint256 sh=p.v.balanceOf(address(b));uint256 holding=h.realAssets();h.fixForceValue();p.v.accrueInterest();
  (bool ok,bytes memory ret)=b.exec(address(p.v),abi.encodeCall(Vault.forceDeallocate,(address(h),bytes(""),99e6,address(b))));refused("T3d_force_refused",ok,ret,OrdinaryCash.selector);cmp("T3d_no_force_pay",USDG.balanceOf(address(b)),cash);cmp("T3d_no_force_burn",p.v.balanceOf(address(b)),sh);cmp("T3d_no_force_sale",h.realAssets(),holding);
  uint256 expected=p.v.previewWithdraw(100e6);(ok,)=wd(b,p.v,100e6);yes("T3d_actual_main_paid",ok);cmp("T3d_cash",USDG.balanceOf(address(b))-cash,100e6);cmp("T3d_no_charge",sh-p.v.balanceOf(address(b)),expected);cmp("T3d_holding_unchanged",h.realAssets(),holding);
 }
}
