// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Vault,Token} from "../interfaces/Core.sol";
import {TestHoldingAdapter,MainAdapter,NoAmount} from "./Adapters.sol";
contract ForceRouter {
 Vault public immutable vault;
 TestHoldingAdapter public immutable holding;
 constructor(address v,address h){vault=Vault(v);holding=TestHoldingAdapter(h);require(address(holding.parent())==v);}
 // Quote only: probes are rollback-only withdrawals from the underlying main vault.
 // No parent accrual or withdrawal occurs here.
 function _liquid(uint256 amount) internal returns(uint256){
  uint256 idle=Token(vault.asset()).balanceOf(address(vault));if(idle>=amount)return amount;
  address route=vault.liquidityAdapter();return route==address(0)?idle:idle+MainAdapter(route).ordinaryCapacity(amount-idle);
 }
 // R9/R11: the native vault spends only the caller's shares, exactly as each exit requires.
 // The router never receives shares, takes an allowance itself, or selects another lender.
 function force(uint256 amount) external {
  if(amount==0)revert NoAmount();uint256 liquid=_liquid(amount);
  if(liquid==amount){vault.withdraw(amount,msg.sender,msg.sender);return;}
  // R9 clarification: freeze the holding FIRST, before the parent can accrue.
  // The liquid withdrawal must follow this freeze; otherwise AccrueFirst refuses it.
  holding.fixForceValue();
  vault.accrueInterest();
  if(liquid!=0)vault.withdraw(liquid,msg.sender,msg.sender);
  uint256 rest=amount-liquid;
  // A main withdrawal can trim extra cash into idle; pay that part without a charge as well.
  uint256 extra=_liquid(rest);if(extra!=0){vault.withdraw(extra,msg.sender,msg.sender);rest-=extra;}
  if(rest!=0){vault.forceDeallocate(address(holding),"",rest,msg.sender);vault.withdraw(rest,msg.sender,msg.sender);}
 }
}
