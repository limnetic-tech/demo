// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {Addresses} from "../interfaces/Addresses.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,TestHoldingAdapter} from "../contracts/Adapters.sol";
import {ForceRouter} from "../contracts/ForceRouter.sol";
contract T3i_MixedCash is Scenario {
 Parts p;ReadingDouble s;ReadingDouble ms;RecorderFixture r;MainAdapter m;TestHoldingAdapter h;ForceRouter router;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(38,RATE);(s,r)=makeRecorder(4000e6);m=ab.main(address(p.v),address(s),address(r));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));(ms,h)=hold(p);p.c.setInitial(RATE,address(m));p.g.finish();seed(p);funds(a,p.v,1000e6);funds(b,p.v,2000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3i_a",ok);(ok,)=dep(b,p.v,2000e6,address(b));yes("T3i_b",ok);put(p,ms,h,2000e6);lock(p,address(m),address(r));router=new ForceRouter(address(p.v),address(h));cmp("T3i_no_idle_initial",USDG.balanceOf(address(p.v)),0);}
 function step2() external {mark(s,0);mark(ms,2000e6);funds(stranger,p.v,1);(bool ok,)=dep(stranger,p.v,1,address(stranger));yes("T3i_atom_deposit",ok);cmp("T3i_idle_atom",USDG.balanceOf(address(p.v)),1);(ok,)=b.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),type(uint256).max)));yes("T3i_approved",ok);yes("T3i_refresh",h.refresh());}
 // U: the harness sets main idle to USD 50; the lending contract holds zero USDG. Our F reader fails.
 function step3() external {s.set(0,0,1);mark(ms,2000e6);cmp("T3i_main_idle_fixture",USDG.balanceOf(Addresses.MAIN_VAULT),50e6);cmp("T3i_market_dry_fixture",USDG.balanceOf(Addresses.MORPHO),0);yes("T3i_holding_above_cash",m.realAssets()>50e6);uint256 amount=149e6+1;uint256 cash=USDG.balanceOf(address(b));uint256 book=p.v.totalAssets();uint256 sold=h.disposed();cmp("T3i_before_accrual",p.v.firstTotalAssets(),0);(bool ok,)=b.exec(address(router),abi.encodeCall(router.force,(amount)));yes("T3i_mixed_pays",ok);cmp("T3i_full_paid",USDG.balanceOf(address(b))-cash,amount);cmp("T3i_force_only_rest",h.disposed()-sold,99e6);cmp("T3i_rest_charge",book-p.v._totalAssets(),amount+990000);cmp("T3i_idle_consumed",USDG.balanceOf(address(p.v)),0);cmp("T3i_main_cash_consumed",USDG.balanceOf(Addresses.MAIN_VAULT),0);yes("T3i_dry_holding_remains",m.realAssets()>0);}
}
