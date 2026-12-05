// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario,Actor} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter} from "../contracts/Adapters.sol";
import {Locked} from "../contracts/Control.sol";
interface ShareTransfer {function transferFrom(address,address,uint256) external returns(bool);}
contract T5_Seed is Scenario {
 Parts p;uint256 seedShares;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(5,RATE);(ReadingDouble fs,RecorderFixture r)=makeRecorder(0);MainAdapter m=ab.main(address(p.v),address(fs),address(r));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));p.c.setInitial(RATE,address(m));funds(a,p.v,100e6);funds(b,p.v,100e6);(bool ok,bytes memory ret)=dep(a,p.v,1,address(a));refused("T5_before_ready",ok,ret,NO_DEPOSIT);p.g.finish();lock(p,address(m),address(r));seed(p);cmp("T5_force_charge",p.v.forceDeallocatePenalty(address(m)),1e16);yes("T5_recorder_ready",r.count()==168&&r.fresh());seedShares=p.v.balanceOf(address(p.seed));cmp("T5_seed",seedShares,1000e18);yes("T5_roles",p.v.isAllocator(address(p.c))&&!p.v.isAllocator(address(this))&&!p.v.isAllocator(address(stranger)));cmp("T5_zero_perf",p.v.performanceFee(),0);cmp("T5_zero_management",p.v.managementFee(),0);yes("T5_gates",p.v.sendAssetsGate()==address(p.g)&&p.v.sendSharesGate()==address(p.g)&&p.v.receiveAssetsGate()==address(0)&&p.v.receiveSharesGate()==address(0));yes("T5_role_locked",p.v.abdicated(Vault.setIsAllocator.selector));}
 function small(Parts memory z,Actor who,uint256 amt,bytes32 id) internal {uint256 expected=z.v.previewDeposit(amt);uint256 old=z.v.balanceOf(address(who));(bool ok,)=dep(who,z.v,amt,address(who));uint256 got=z.v.balanceOf(address(who))-old;uint256 claim=z.v.previewRedeem(got);emit Check(id,ok&&got>0&&got==expected&&claim<=amt&&amt-claim<=1,claim,amt,"rounding at most one USDG atom");}
 function step2() external {small(p,a,1,"T5_atom");small(p,a,10e6,"T5_small");(bool ok,bytes memory ret)=stranger.exec(address(p.v),abi.encodeCall(Vault.redeem,(seedShares,address(stranger),address(p.seed))));refused("T5_seed_redeem",ok,ret,NO_SHARES);(ok,ret)=stranger.exec(address(p.v),abi.encodeCall(ShareTransfer.transferFrom,(address(p.seed),address(stranger),1)));refused("T5_seed_transfer",ok,ret,NO_SHARES);(ok,ret)=stranger.exec(address(p.seed),abi.encodeCall(Vault.redeem,(seedShares,address(stranger),address(p.seed))));refused("T5_lock_no_exec",ok,ret,Locked.selector);(ok,ret)=stranger.exec(address(p.v),abi.encodeCall(Vault.setCurator,(address(stranger))));refused("T5_no_role_change",ok,ret,UNAUTHORIZED);(ok,ret)=stranger.exec(address(p.v),abi.encodeCall(Vault.submit,(abi.encodeCall(Vault.setIsAllocator,(address(stranger),true)))));refused("T5_no_role_submit",ok,ret,UNAUTHORIZED);require(USDG.transfer(address(p.v),1000e6));}
 function step3() external {p.v.accrueInterest();small(p,b,1,"T5_donation_atom");small(p,b,10e6,"T5_donation_small");cmp("T5_seed_unchanged",p.v.balanceOf(address(p.seed)),seedShares); }
}
