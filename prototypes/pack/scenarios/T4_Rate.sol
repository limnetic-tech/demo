// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
contract T4_Rate is Scenario {
 Parts p;uint256 donationAt;uint256 waitSeconds;
 uint256 constant BASE=100000e6;uint256 constant TOL=10e6;uint256 constant R=2e18/uint256(365 days);
 constructor(address x,address y) Scenario(x,y){}
 function init(uint256 salt) internal {p=create(salt,RATE);p.g.finish();lock(p,address(0),address(0));seed(p);funds(a,p.v,99000e6);funds(b,p.v,10e6);(bool ok,)=dep(a,p.v,99000e6,address(a));require(ok);}
 function gift(uint256 divisor,bytes32 infoId) internal {p.v.accrueInterest();require(p.v.totalAssets()==BASE&&USDG.balanceOf(address(p.v))==BASE,"fixture book");uint256 g=BASE/divisor;require(USDG.transfer(address(p.v),g));donationAt=block.timestamp;uint256 tolerance=(BASE+g)/10000;if(tolerance>TOL)tolerance=TOL;uint256 excess=g>tolerance?g-tolerance:0;waitSeconds=(excess*1e18+BASE*R-1)/(BASE*R);emit Info(infoId,waitSeconds);}
 function projected() internal view returns(uint256){return BASE+BASE*R*(block.timestamp-donationAt)/1e18;}
 function step1() external {actors();init(4);cmp("T4_seeded",p.v.totalAssets(),BASE);cmp("T4_rate",p.v.maxRate(),R);}
 function step2() external {gift(10000,"T4_001_wait_s");cmp("T4_001_no_wait",waitSeconds,0);cmp("T4_001_cap",p.v.totalAssets(),BASE);(bool ok,)=dep(b,p.v,1e6,address(b));yes("T4_001_open",ok);}
 function step3() external {init(43);gift(1000,"T4_01_wait_s");cmp("T4_01_exact_wait",waitSeconds,14192);(bool ok,bytes memory ret)=dep(b,p.v,1e6,address(b));refused("T4_01_shut",ok,ret,NO_DEPOSIT);}
 function step4() external {cmp("T4_01_before",block.timestamp-donationAt,waitSeconds-1);cmp("T4_01_cap_before",p.v.totalAssets(),projected());(bool ok,bytes memory ret)=dep(b,p.v,1e6,address(b));refused("T4_01_still_shut",ok,ret,NO_DEPOSIT);emit Info("T4_01_last_shut_s",block.timestamp-donationAt);}
 function step5() external {cmp("T4_01_after",block.timestamp-donationAt,waitSeconds+1);cmp("T4_01_cap_after",p.v.totalAssets(),projected());(bool ok,)=dep(b,p.v,1e6,address(b));yes("T4_01_open",ok);emit Info("T4_01_first_open_s",block.timestamp-donationAt);}
}
