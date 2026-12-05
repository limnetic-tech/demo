// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter,ChangedValue} from "../contracts/Adapters.sol";
import {ForceRouter} from "../contracts/ForceRouter.sol";
contract T3h_AgeAllowance is Scenario {
 Parts p;ReadingDouble s;TestHoldingAdapter h;ForceRouter router;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(37,RATE);(s,h)=hold(p);p.g.finish();seed(p);funds(a,p.v,1000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3h_deposit",ok);put(p,s,h,2000e6);lock(p,address(0),address(0));router=new ForceRouter(address(p.v),address(h));cmp("T3h_idle",USDG.balanceOf(address(p.v)),0);}
 function step2() external {mark(s,2000e6);cmp("T3h_age_3599",block.timestamp-h.refreshedAt(),3599);uint256 expected=p.v.previewWithdraw(99e6)+p.v.previewWithdraw(990000);uint256 sh=p.v.balanceOf(address(a));uint256 cash=USDG.balanceOf(address(a));(bool ok,)=a.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),expected-1)));yes("T3h_short_approved",ok);bytes memory ret;(ok,ret)=a.exec(address(router),abi.encodeCall(router.force,(99e6)));panic11("T3h_short_refused",ok,ret);cmp("T3h_short_no_burn",p.v.balanceOf(address(a)),sh);cmp("T3h_short_no_pay",USDG.balanceOf(address(a)),cash);(ok,)=a.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),expected)));yes("T3h_exact_approved",ok);(ok,)=a.exec(address(router),abi.encodeCall(router.force,(99e6)));yes("T3h_age_3599_pays",ok);cmp("T3h_paid",USDG.balanceOf(address(a))-cash,99e6);cmp("T3h_exact_burn",sh-p.v.balanceOf(address(a)),expected);cmp("T3h_allowance_zero",p.v.allowance(address(a),address(router)),0);}
 function step3() external {mark(s,2000e6);cmp("T3h_age_3600",block.timestamp-h.refreshedAt(),3600);(bool liveOk,uint256 v,)=h.live();yes("T3h_live_equal",liveOk&&v==h.lastGood());(bool ok,)=a.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),type(uint256).max)));yes("T3h_stale_approved",ok);uint256 sh=p.v.balanceOf(address(a));uint256 cash=USDG.balanceOf(address(a));uint256 sold=h.disposed();bytes memory ret;(ok,ret)=a.exec(address(router),abi.encodeCall(router.force,(99e6)));refused("T3h_age_3600_refused",ok,ret,ChangedValue.selector);cmp("T3h_stale_no_burn",p.v.balanceOf(address(a)),sh);cmp("T3h_stale_no_pay",USDG.balanceOf(address(a)),cash);cmp("T3h_stale_no_sale",h.disposed(),sold);yes("T3h_refresh",h.refresh());}
 function step4() external {mark(s,2000e6);uint256 cash=USDG.balanceOf(address(a));(bool ok,)=a.exec(address(router),abi.encodeCall(router.force,(99e6)));yes("T3h_fresh_again",ok);cmp("T3h_fresh_paid",USDG.balanceOf(address(a))-cash,99e6);}
}
