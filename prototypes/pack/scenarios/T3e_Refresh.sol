// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter,ChangedValue} from "../contracts/Adapters.sol";
import {ForceRouter} from "../contracts/ForceRouter.sol";
contract T3e_Refresh is Scenario {
 Parts p;ReadingDouble s;TestHoldingAdapter h;ForceRouter router;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(34,RATE);(s,h)=hold(p);p.g.finish();seed(p);funds(a,p.v,1000e6);funds(b,p.v,1000e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T3e_deposit_a",ok);(ok,)=dep(b,p.v,1000e6,address(b));yes("T3e_deposit_b",ok);put(p,s,h,3000e6);lock(p,address(0),address(0));router=new ForceRouter(address(p.v),address(h));(ok,)=a.exec(address(p.v),abi.encodeCall(Vault.approve,(address(router),type(uint256).max)));yes("T3e_approved",ok);}
 function refreshByStranger(bytes32 id) internal {(bool ok,bytes memory ret)=stranger.exec(address(h),abi.encodeCall(h.refresh,()));yes(id,ok&&abi.decode(ret,(bool)));}
 function pay(bytes32 id,bytes32 paidId,bytes32 soldId) internal {uint256 cash=USDG.balanceOf(address(a));uint256 sold=h.disposed();(bool ok,)=a.exec(address(router),abi.encodeCall(router.force,(99e6)));yes(id,ok);cmp(paidId,USDG.balanceOf(address(a))-cash,99e6);cmp(soldId,h.disposed()-sold,99e6);}
 function step2() external {uint256 at=h.refreshedAt();mark(s,3000e6);refreshByStranger("T3e_stranger_refresh");refreshByStranger("T3e_stranger_repeat");cmp("T3e_old_date",h.earlierAt(),at);cmp("T3e_old_value",h.earlierGood(),3000e6);pay("T3e_same_second_pays","T3e_paid","T3e_sold");}
 function step3() external {uint256 at=h.refreshedAt();uint256 old=h.realAssets();uint256 cash=USDG.balanceOf(address(a));uint256 sh=p.v.balanceOf(address(a));uint256 sold=h.disposed();mark(s,3000e6+1);refreshByStranger("T3e_changed_refresh");refreshByStranger("T3e_changed_repeat");cmp("T3e_prior_not_overwritten",h.earlierAt(),at);cmp("T3e_prior_net",h.earlierGood(),old);(bool ok,bytes memory ret)=a.exec(address(router),abi.encodeCall(router.force,(99e6)));refused("T3e_changed_refused",ok,ret,ChangedValue.selector);cmp("T3e_no_burn",p.v.balanceOf(address(a)),sh);cmp("T3e_no_pay",USDG.balanceOf(address(a)),cash);cmp("T3e_no_sale",h.disposed(),sold);mark(s,3000e6);refreshByStranger("T3e_restored_refresh");pay("T3e_restored_pays","T3e_restored_paid","T3e_restored_sold");}
}
