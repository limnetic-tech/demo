// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter} from "../contracts/Adapters.sol";
contract T2_Fallback is Scenario {
 Parts p;ReadingDouble s;ReadingDouble t;TestHoldingAdapter h;TestHoldingAdapter j;uint256 started;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(2,RATE);(s,h)=hold(p);(t,j)=hold(p);p.g.finish();seed(p);funds(a,p.v,119000e6);funds(b,p.v,1000e6);(bool ok,)=dep(a,p.v,119000e6,address(a));yes("T2_deposit",ok);put(p,s,h,50000e6);put(p,t,j,50000e6);lock(p,address(0),address(0));started=block.timestamp;cmp("T2_last_good",h.lastGood(),50000e6);cmp("T2_two_good",j.lastGood(),50000e6);}
 function step2() external {s.set(0,started,1);t.set(0,started,2);cmp("T2_failed_mark",h.realAssets(),50000e6);cmp("T2_gas_hog_mark",j.realAssets(),50000e6);uint256 bal=USDG.balanceOf(address(a));(bool ok,)=wd(a,p.v,10000e6);yes("T2_exit",ok);cmp("T2_paid",USDG.balanceOf(address(a))-bal,10000e6);cmp("T2_age_not_renewed",h.goodAt(),started);cmp("T2_gas_age",j.goodAt(),started);bytes memory ret;(ok,ret)=dep(b,p.v,1e6,address(b));refused("T2_deposit_refused",ok,ret,NO_DEPOSIT);}
 function step3() external {cmp("T2_before_72h",block.timestamp-started,72 hours-1);cmp("T2_before_cut",h.realAssets(),50000e6);s.set(90000e6,started,0);cmp("T2_stale_answers",h.realAssets(),50000e6);(bool ok,bytes memory ret)=dep(b,p.v,1e6,address(b));refused("T2_stale_refused",ok,ret,NO_DEPOSIT);}
 function step4() external {cmp("T2_at_72h",block.timestamp-started,72 hours);cmp("T2_cut",h.realAssets(),40000e6);cmp("T2_second_cut",j.realAssets(),40000e6);p.v.accrueInterest();cmp("T2_book_cut",p.v.totalAssets(),90000e6);}
 function step5() external {mark(s,49000e6);mark(t,48000e6);yes("T2_refresh",h.refresh()&&j.refresh());cmp("T2_recovered_one",h.realAssets(),49000e6);cmp("T2_recovered_two",j.realAssets(),48000e6);cmp("T2_new_time",h.goodAt(),block.timestamp);}
}
