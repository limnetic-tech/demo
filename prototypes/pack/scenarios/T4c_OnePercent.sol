// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
contract T4c_OnePercent is Scenario {
 Parts p;uint256 donationAt;uint256 waitSeconds;
 uint256 constant BASE=100000e6;uint256 constant R=2e18/uint256(365 days);uint256 constant TOL=10e6;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(44,RATE);p.g.finish();lock(p,address(0),address(0));seed(p);funds(a,p.v,99000e6);funds(b,p.v,10e6);(bool ok,)=dep(a,p.v,99000e6,address(a));yes("T4c_seeded",ok);cmp("T4c_book",p.v.totalAssets(),BASE);}
 function step2() external {p.v.accrueInterest();require(p.v.totalAssets()==BASE&&USDG.balanceOf(address(p.v))==BASE,"fixture book");uint256 g=BASE/100;require(USDG.transfer(address(p.v),g));donationAt=block.timestamp;uint256 tol=(BASE+g)/10000;if(tol>TOL)tol=TOL;waitSeconds=((g-tol)*1e18+BASE*R-1)/(BASE*R);emit Info("T4_1_wait_s",waitSeconds);cmp("T4_1_exact_wait",waitSeconds,156104);(bool ok,bytes memory ret)=dep(b,p.v,1e6,address(b));refused("T4_1_shut",ok,ret,NO_DEPOSIT);(ok,ret)=stranger.exec(address(p.v),abi.encodeCall(Vault.setMaxRate,(RATE/2)));refused("T4_rate_role",ok,ret,UNAUTHORIZED);}
 function projected() internal view returns(uint256){return BASE+BASE*R*(block.timestamp-donationAt)/1e18;}
 function step3() external {cmp("T4_1_before",block.timestamp-donationAt,waitSeconds-1);cmp("T4_1_cap_before",p.v.totalAssets(),projected());(bool ok,bytes memory ret)=dep(b,p.v,1e6,address(b));refused("T4_1_still_shut",ok,ret,NO_DEPOSIT);emit Info("T4_1_last_shut_s",block.timestamp-donationAt);}
 function step4() external {cmp("T4_1_after",block.timestamp-donationAt,waitSeconds+1);cmp("T4_1_cap_after",p.v.totalAssets(),projected());(bool ok,)=dep(b,p.v,1e6,address(b));yes("T4_1_open",ok);emit Info("T4_1_first_open_s",block.timestamp-donationAt);}
 function step5() external {p.v.accrueInterest();uint256 book=p.v.totalAssets();uint256 reward=book/100;require(USDG.transfer(address(p.v),reward));uint256 real=USDG.balanceOf(address(p.v));uint256 tol=real/10000;if(tol>TOL)tol=TOL;emit Info("T4_reward_wait_s",((real-book-tol)*1e18+book*R-1)/(book*R));cmp("T4_reward_cap",p.v.totalAssets(),book);(bool ok,bytes memory ret)=dep(b,p.v,1e6,address(b));refused("T4_reward_shut",ok,ret,NO_DEPOSIT);uint256 bal=USDG.balanceOf(address(a));(ok,)=wd(a,p.v,100e6);yes("T4_exit_during_lag",ok);cmp("T4_paid_during_lag",USDG.balanceOf(address(a))-bal,100e6);}
}
