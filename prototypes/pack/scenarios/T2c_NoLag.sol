// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble} from "../contracts/Doubles.sol";
import {TestHoldingAdapter} from "../contracts/Adapters.sol";
contract T2c_NoLag is Scenario {
 Parts p;ReadingDouble s;TestHoldingAdapter h;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();p=create(22,RATE);(s,h)=hold(p);h.refresh();p.g.finish();lock(p,address(0),address(0));seed(p);funds(a,p.v,10e6);yes("T2c_open_control",p.v.canSendAssets(address(a)));cmp("T2c_zero_holding",h.realAssets(),0);}
 function step2() external {s.set(0,block.timestamp,1);p.v.accrueInterest();(bool valid,uint256 economic)=p.g.economic();yes("T2c_only_read_fails",!valid);cmp("T2c_no_lag",economic,p.v._totalAssets());(bool ok,bytes memory ret)=dep(a,p.v,1e6,address(a));refused("T2c_fail_only_refusal",ok,ret,NO_DEPOSIT);}
}
