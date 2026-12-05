// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
contract T5b_Unseeded is Scenario {
 Parts q;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();q=create(51,RATE);q.g.finish();lock(q,address(0),address(0));funds(a,q.v,10e6);funds(b,q.v,10e6);uint256 expected=q.v.previewDeposit(1);(bool ok,)=dep(a,q.v,1,address(a));yes("T5b_atom",ok&&q.v.balanceOf(address(a))==expected&&expected>0);require(USDG.transfer(address(q.v),1000e6));}
 function step2() external {(bool ok,bytes memory ret)=dep(b,q.v,1,address(b));refused("T5b_unseeded_lag",ok,ret,NO_DEPOSIT);emit Info("T5b_unseeded_book",q.v.totalAssets());emit Info("T5b_unseeded_cash",USDG.balanceOf(address(q.v)));}
}
