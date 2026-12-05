// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {MainCash} from "../contracts/Adapters.sol";
contract CashBoundFixture is MainCash {
 function capped(uint256 marketCash,uint256 claim,uint256 balance) external pure returns(uint256){return _boundedCash(marketCash,claim,balance);}
}
contract T1c_Claim is Scenario {
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {CashBoundFixture f=new CashBoundFixture();cmp("T1c_claim_binds",f.capped(5000e6,1000e6,9000e6),1000e6);cmp("T1c_claim_minus_atom",f.capped(1000e6-1,1000e6,9000e6),1000e6-1);cmp("T1c_claim_plus_atom",f.capped(1000e6+1,1000e6,9000e6),1000e6);cmp("T1c_balance_binds",f.capped(5000e6,4000e6,500e6),500e6);}
}
