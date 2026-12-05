// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault} from "../interfaces/Core.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter} from "../contracts/Adapters.sol";
contract T4b_Yield is Scenario {
 Parts p;Parts q;ReadingDouble s;ReadingDouble t;TestHoldingAdapter h;TestHoldingAdapter j;uint256 constant BASE=100000e6;
 constructor(address x,address y) Scenario(x,y){}
 function init(uint256 salt,uint256 rate) internal returns(Parts memory z,ReadingDouble src,TestHoldingAdapter ad){z=create(salt,rate);(src,ad)=hold(z);z.g.finish();seed(z);funds(a,z.v,99000e6);(bool ok,)=dep(a,z.v,99000e6,address(a));require(ok);put(z,src,ad,BASE);lock(z,address(0),address(0));funds(b,z.v,10e6);}
 function step1() external {actors();(p,s,h)=init(41,RATE);(q,t,j)=init(42,3e16/uint256(365 days));cmp("T4b_high_cap",p.v.maxRate(),RATE);cmp("T4b_low_cap",q.v.maxRate(),3e16/uint256(365 days));}
 function step2() external {uint256 v=BASE+BASE*4*14/(100*365);mark(s,v);mark(t,v);h.refresh();j.refresh();p.v.accrueInterest();q.v.accrueInterest();cmp("T4b_high_recognised",p.v.totalAssets(),v);yes("T4b_low_lag",v-q.v.totalAssets()>q.g.tolerance(v));(bool ok,)=dep(b,p.v,1e6,address(b));yes("T4b_high_open",ok);bytes memory ret;(ok,ret)=dep(b,q.v,1e6,address(b));refused("T4b_low_closed",ok,ret,NO_DEPOSIT);}
 function step3() external {mark(s,BASE/2);h.refresh();p.v.accrueInterest();cmp("T4b_loss_in_full",p.v.totalAssets(),BASE/2+1e6);}
}
