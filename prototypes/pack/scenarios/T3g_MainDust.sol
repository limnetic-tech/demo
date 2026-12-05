// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,TestHoldingAdapter} from "../contracts/Adapters.sol";
import {ForceRouter} from "../contracts/ForceRouter.sol";
contract T3g_MainDust is Scenario {
 Parts p;ReadingDouble s;ReadingDouble ms;RecorderFixture r;MainAdapter m;TestHoldingAdapter h;ForceRouter router;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(36,RATE);(s,r)=makeRecorder(4000e6);m=ab.main(address(p.v),address(s),address(r));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));(ms,h)=hold(p);p.c.setInitial(RATE,address(m));p.g.finish();seed(p);funds(a,p.v,1000e6);funds(b,p.v,3000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3g_a",ok);(ok,)=dep(b,p.v,3000e6,address(b));yes("T3g_b",ok);put(p,ms,h,3000e6);lock(p,address(m),address(r));router=new ForceRouter(address(p.v),address(h));cmp("T3g_idle_empty",USDG.balanceOf(address(p.v)),0);yes("T3g_main_positive",m.realAssets()>1900e6);}
 function step2() external {s.set(0,0,1);mark(ms,3000e6);(bool ok,)=b.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),type(uint256).max)));yes("T3g_b_approved",ok);uint256 book=p.v.totalAssets();uint256 cash=USDG.balanceOf(address(b));uint256 sold=h.disposed();(ok,)=b.exec(address(router),abi.encodeCall(router.force,(100e6)));yes("T3g_liquid_only",ok);cmp("T3g_liquid_paid",USDG.balanceOf(address(b))-cash,100e6);cmp("T3g_liquid_no_charge",book-p.v._totalAssets(),100e6);cmp("T3g_liquid_no_sale",h.disposed(),sold);}
 function step3() external {mark(ms,3000e6);uint256 claim=m.realAssets();yes("T3g_drain_precondition",claim>101&&p.v.previewRedeem(p.v.balanceOf(address(b)))>claim);(bool ok,)=wd(b,p.v,claim-101);yes("T3g_drained_to_dust",ok);yes("T3g_dust_exists",m.realAssets()>0&&m.realAssets()<1000);(ok,)=a.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),type(uint256).max)));yes("T3g_a_approved",ok);yes("T3g_refresh",h.refresh());}
 function step4() external {mark(ms,3000e6);(bool fOk,)=m.cashReading();yes("T3g_F_failed",!fOk);uint256 dust=m.realAssets();yes("T3g_dust_at_force",dust>0&&dust<1000);uint256 amount=99e6+dust;uint256 book=p.v.totalAssets();uint256 cash=USDG.balanceOf(address(a));uint256 sold=h.disposed();cmp("T3g_before_accrual",p.v.firstTotalAssets(),0);(bool ok,)=a.exec(address(router),abi.encodeCall(router.force,(amount)));yes("T3g_dust_cannot_block",ok);cmp("T3g_full_paid",USDG.balanceOf(address(a))-cash,amount);cmp("T3g_force_only_rest",h.disposed()-sold,99e6);cmp("T3g_rest_charge",book-p.v._totalAssets(),amount+990000);cmp("T3g_dust_gone",m.realAssets(),0);}
}
