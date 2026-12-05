// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {MainCash} from "../contracts/Adapters.sol";
import {Addresses} from "../interfaces/Addresses.sol";
// U: harness replaces only the two named read dependencies in this isolated test.
contract ClaimLowDouble {function expectedSupplyAssets(bytes32) external pure returns(uint256){return 1000e6;}}
contract ClaimHighDouble {function expectedSupplyAssets(bytes32) external pure returns(uint256){return 6000e6;}}
contract MarketCashDouble {function market(bytes32) external pure returns(uint128,uint128,uint128,uint128,uint128,uint128){return(6000e6,6000e6,1000e6,1000e6,0,0);}}
contract T1d_CashClaim is Scenario {
 MainCash lens;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {lens=ab.cash();}
 function step2() external {(uint256 f,)=lens.read();cmp("T1d_idle_fixture",USDG.balanceOf(Addresses.MAIN_VAULT),1e6);cmp("T1d_market_balance_fixture",USDG.balanceOf(Addresses.MORPHO),9000e6);cmp("T1d_read_claim_binds",f,1001e6);}
 function step3() external {(uint256 f,)=lens.read();cmp("T1d_read_market_binds",f,5001e6);}
}
