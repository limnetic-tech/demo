// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {Addresses} from "../interfaces/Addresses.sol";
import {MainCash} from "../contracts/Adapters.sol";
contract T1b_Cash is Scenario {
 MainCash lens;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();lens=ab.cash();(uint256 f,)=lens.read();emit Info("T1b_F",f);yes("T1b_covers_idle",f>=USDG.balanceOf(Addresses.MAIN_VAULT));Vault main=Vault(Addresses.MAIN_VAULT);funds(a,main,1000e6);(bool ok,)=dep(a,main,1000e6,address(a));yes("T1b_real_deposit",ok);}
 function step2() external {Vault main=Vault(Addresses.MAIN_VAULT);(uint256 f,)=lens.read();uint256 claim=main.previewRedeem(main.balanceOf(address(this)));emit Info("T1b_F_now",f);emit Info("T1b_claim",claim);bool enough=claim>f&&f>USDG.balanceOf(address(main))&&main.balanceOf(address(this))<=main.totalSupply();yes("T1b_claim_precondition",enough);if(!enough)return;
  // PROTOTYPE: harness-funded main shares and small idle balance are synthetic. No actual ownership claim.
  (bool ok,bytes memory ret)=address(main).call(abi.encodeCall(Vault.withdraw,(f+1,address(this),address(this))));emit Check("T1b_F_plus_atom",!ok&&keccak256(ret)==keccak256(abi.encodeWithSignature("Error(string)","insufficient liquidity")),ret.length,100,"expected market liquidity error, not insufficient shares");uint256 bal=USDG.balanceOf(address(this));(ok,)=address(main).call(abi.encodeCall(Vault.withdraw,(f,address(this),address(this))));yes("T1b_F_withdraw",ok);cmp("T1b_cash_received",USDG.balanceOf(address(this))-bal,f);
 }
}
