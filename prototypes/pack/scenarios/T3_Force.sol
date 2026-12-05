// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario,Actor} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter,AccrueFirst,OrdinaryCash,Floor99,ChangedValue} from "../contracts/Adapters.sol";
contract T3_Force is Scenario {
 Parts p;ReadingDouble s;TestHoldingAdapter h;uint256 constant GROSS=9900e6;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(3,RATE);(s,h)=hold(p);p.g.finish();seed(p);funds(a,p.v,5000e6);funds(b,p.v,4000e6);(bool ok,)=dep(a,p.v,5000e6,address(a));yes("T3_deposit_a",ok);(ok,)=dep(b,p.v,4000e6,address(b));yes("T3_deposit_b",ok);put(p,s,h,GROSS);lock(p,address(0),address(0));cmp("T3_idle",USDG.balanceOf(address(p.v)),100e6);}
 function forceData(uint256 amount,address onBehalf) internal view returns(bytes memory){return abi.encodeCall(Vault.forceDeallocate,(address(h),bytes(""),amount,onBehalf));}
 function step2() external {mark(s,GROSS);h.fixForceValue();(bool ok,bytes memory ret)=a.exec(address(p.v),forceData(99e6,address(a)));refused("T3_accrual_required",ok,ret,AccrueFirst.selector);p.v.accrueInterest();(ok,ret)=a.exec(address(p.v),forceData(99e6,address(a)));refused("T3_ordinary_first",ok,ret,OrdinaryCash.selector);uint256 before_=p.v.balanceOf(address(a));uint256 expected=p.v.previewWithdraw(100e6);uint256 cash=USDG.balanceOf(address(a));(ok,)=wd(a,p.v,100e6);yes("T3_ordinary_exit",ok);cmp("T3_ordinary_paid",USDG.balanceOf(address(a))-cash,100e6);cmp("T3_no_penalty",before_-p.v.balanceOf(address(a)),expected);}
 function step3() external {mark(s,GROSS);h.fixForceValue();p.v.accrueInterest();(bool ok,bytes memory ret)=b.exec(address(p.v),forceData(99e6,address(a)));panic11("T3_no_allowance",ok,ret);mark(s,GROSS+1);(ok,ret)=a.exec(address(p.v),forceData(99e6,address(a)));refused("T3_changed_mark",ok,ret,ChangedValue.selector);mark(s,GROSS);h.setLoss(10100);(ok,ret)=a.exec(address(p.v),forceData(99e6,address(a)));refused("T3_over_floor",ok,ret,Floor99.selector);h.setLoss(2000);_batch(998e6+1,1000e6+2,"T3_cost_020","T3_paid_020","T3_charge_020","T3_remain_020");}
 function step4() external {mark(s,GROSS);require(h.refresh());}
 function step5() external {mark(s,GROSS);h.fixForceValue();p.v.accrueInterest();_checkRetained("T3_retained_020");h.setLoss(10000);_batch(99e6,100e6,"T3_cost_100","T3_paid_100","T3_charge_100","T3_remain_100");}
 function step6() external {mark(s,GROSS);h.refresh();p.v.accrueInterest();_checkRetained("T3_retained_100");}
 uint256 private retainedClaim;uint256 private unchargedClaim;
 function _checkRetained(bytes32 id) internal {uint256 claim=p.v.previewRedeem(p.v.balanceOf(address(b)));emit Check(id,claim+1>=retainedClaim&&claim<=retainedClaim+1&&claim>unchargedClaim,claim,retainedClaim,"remaining claim after recognition; greater than same sale without charge");emit Info(id=="T3_retained_020"?bytes32("T3_without_charge_020"):bytes32("T3_without_charge_100"),unchargedClaim);}
 struct Snap {uint256 book;uint256 mark;uint256 shares;uint256 cash;uint256 penalty;uint256 expected;uint256 supply;uint256 plainBurn;uint256 bShares;}
 function _batch(uint256 amount,uint256 sold,bytes32 okId,bytes32 payId,bytes32 chargeId,bytes32 remainId) internal {
  Snap memory z;z.book=p.v.totalAssets();z.mark=h.realAssets();z.shares=p.v.balanceOf(address(a));z.cash=USDG.balanceOf(address(a));z.penalty=(amount+99)/100;z.plainBurn=p.v.previewWithdraw(amount);z.expected=z.plainBurn+p.v.previewWithdraw(z.penalty);z.supply=p.v.totalSupply();z.bShares=p.v.balanceOf(address(b));
  bytes[] memory data=new bytes[](3);data[0]=abi.encodeCall(Vault.accrueInterest,());data[1]=forceData(amount,address(a));data[2]=abi.encodeCall(Vault.withdraw,(amount,address(a),address(a)));(bool ok,)=a.exec(address(p.v),abi.encodeCall(Vault.multicall,(data)));yes(okId,ok);cmp(payId,USDG.balanceOf(address(a))-z.cash,amount);uint256 burned=z.shares-p.v.balanceOf(address(a));yes(chargeId,burned+1>=z.expected&&burned<=z.expected+1&&p.v.totalAssets()==z.book-amount-z.penalty);cmp(remainId,z.mark-h.realAssets(),sold);_retention(z,sold,okId=="T3_cost_020");if(okId=="T3_cost_020"){emit Info("T3_penalty_020",z.penalty);emit Info("T3_loss_020",sold-amount);}else{emit Info("T3_penalty_100",z.penalty);emit Info("T3_loss_100",sold-amount);}
 }
 function _retention(Snap memory z,uint256 sold,bool smallLoss) internal {
  uint256 economic=USDG.balanceOf(address(p.v))+h.realAssets();
  cmp(smallLoss?bytes32("T3_econ_020"):bytes32("T3_econ_100"),economic,z.book-sold);
  cmp(smallLoss?bytes32("T3_other_shares_020"):bytes32("T3_other_shares_100"),p.v.balanceOf(address(b)),z.bShares);
  // Same post-sale assets with and without the charge: the charge burns additional shares and leaves cash in the vault.
  uint256 denominator=p.v.totalSupply()+p.v.virtualShares();
  retainedClaim=z.bShares*(economic+1)/denominator;
  unchargedClaim=z.bShares*(economic+1)/(z.supply-z.plainBurn+p.v.virtualShares());
  emit Check(smallLoss?bytes32("T3_credit_020"):bytes32("T3_credit_100"),retainedClaim>unchargedClaim,retainedClaim,unchargedClaim,"claim with charge exceeds counterfactual without charge");
 }
}
