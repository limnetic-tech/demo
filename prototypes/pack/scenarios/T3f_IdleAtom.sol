// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter,OrdinaryCash} from "../contracts/Adapters.sol";
import {ForceRouter} from "../contracts/ForceRouter.sol";
contract T3f_IdleAtom is Scenario {
 Parts p;ReadingDouble s;TestHoldingAdapter h;ForceRouter router;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(35,RATE);(s,h)=hold(p);p.g.finish();seed(p);funds(a,p.v,1000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3f_deposit",ok);put(p,s,h,2000e6);lock(p,address(0),address(0));router=new ForceRouter(address(p.v),address(h));(ok,)=a.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),type(uint256).max)));yes("T3f_approved",ok);cmp("T3f_initial_idle",USDG.balanceOf(address(p.v)),0);}
 function step2() external {funds(stranger,p.v,1);(bool ok,)=dep(stranger,p.v,1,address(stranger));yes("T3f_atom_deposit",ok);cmp("T3f_idle_atom",USDG.balanceOf(address(p.v)),1);}
 function step3() external {mark(s,2000e6);uint256 book=p.v.totalAssets();uint256 paid=USDG.balanceOf(address(a));uint256 sold=h.disposed();uint256 strangerShares=p.v.balanceOf(address(stranger));cmp("T3f_before_accrual",p.v.firstTotalAssets(),0);(bool ok,)=a.exec(address(router),abi.encodeCall(router.force,(99e6+1)));yes("T3f_atom_cannot_block",ok);cmp("T3f_all_paid",USDG.balanceOf(address(a))-paid,99e6+1);cmp("T3f_force_only_rest",h.disposed()-sold,99e6);cmp("T3f_rest_charge",book-p.v._totalAssets(),99e6+1+990000);cmp("T3f_idle_consumed",USDG.balanceOf(address(p.v)),0);cmp("T3f_stranger_unchanged",p.v.balanceOf(address(stranger)),strangerShares);}
}
