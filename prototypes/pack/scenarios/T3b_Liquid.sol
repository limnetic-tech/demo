// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,TestHoldingAdapter,OrdinaryCash} from "../contracts/Adapters.sol";
contract T3b_Liquid is Scenario {
 Parts p;ReadingDouble s;ReadingDouble markSource;RecorderFixture r;MainAdapter m;TestHoldingAdapter h;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(31,RATE);(s,r)=makeRecorder(4000e6);m=ab.main(address(p.v),address(s),address(r));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));(markSource,h)=hold(p);p.c.setInitial(RATE,address(m));p.g.finish();seed(p);funds(a,p.v,1000e6);funds(b,p.v,2000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3b_a",ok);(ok,)=dep(b,p.v,2000e6,address(b));yes("T3b_b",ok);cmp("T3b_idle_before",USDG.balanceOf(address(p.v)),2000e6);put(p,markSource,h,2000e6);lock(p,address(m),address(r));cmp("T3b_idle_empty",USDG.balanceOf(address(p.v)),0);yes("T3b_main_cash",m.drawable()>100e6);}
 function step2() external {mark(s,4000e6);mark(markSource,2000e6);h.fixForceValue();p.v.accrueInterest();(bool ok,bytes memory ret)=b.exec(address(p.v),abi.encodeCall(Vault.forceDeallocate,(address(h),bytes(""),99e6,address(b))));refused("T3b_force_refused",ok,ret,OrdinaryCash.selector);uint256 cash=USDG.balanceOf(address(b));(ok,)=wd(b,p.v,100e6);yes("T3b_ordinary_main_exit",ok);cmp("T3b_no_charge",USDG.balanceOf(address(b))-cash,100e6);}
 function step3() external {
  mark(s,0);mark(markSource,2000e6);h.fixForceValue();
  cmp("T3b_dry_main",m.drawable(),0);cmp("T3b_dry_idle",USDG.balanceOf(address(p.v)),0);yes("T3b_other_holding",m.realAssets()>0);
  uint256 cash=USDG.balanceOf(address(b));uint256 before_=h.realAssets();
  bytes[] memory data=new bytes[](3);data[0]=abi.encodeCall(Vault.accrueInterest,());data[1]=abi.encodeCall(Vault.forceDeallocate,(address(h),bytes(""),99e6,address(b)));data[2]=abi.encodeCall(Vault.withdraw,(99e6,address(b),address(b)));
  (bool ok,bytes memory ret)=b.exec(address(p.v),abi.encodeCall(Vault.multicall,(data)));emit Check("T3b_dry_force",ok,ret.length>=4?uint32(bytes4(ret)):0,0,"force with other holding and no ordinary cash");
  cmp("T3b_dry_paid",USDG.balanceOf(address(b))-cash,99e6);cmp("T3b_dry_sold",before_-h.realAssets(),99e6);
 }
}
