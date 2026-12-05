// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Source,Token} from "../interfaces/Core.sol";
import {Recorder} from "./Recorder.sol";
import {MainAdapter,CachedAdapter} from "./Adapters.sol";
error FixtureOnly(); error StubFailure();
contract ReadingDouble is Source {
 address immutable boss; constructor(address b){boss=b;} uint256 public value;uint256 public updated;uint8 public mode;
 // PROTOTYPE: model free cash consumed by a draw, plus a separately specified loss of available market cash.
 CachedAdapter private watched;address private receiver;uint256 private anchor;uint256 private extraCashLoss;
 function _drawCash() private view returns(uint256){Token u=watched.token();return u.balanceOf(address(watched))+u.balanceOf(address(watched.parent()))+u.balanceOf(receiver);}
 function trackDraw(address ad,address who,uint256 extra) external {if(msg.sender!=boss)revert FixtureOnly();watched=CachedAdapter(ad);receiver=who;anchor=_drawCash();extraCashLoss=extra;}
 function set(uint256 v,uint256 t,uint8 m) external {if(msg.sender!=boss)revert FixtureOnly();value=v;updated=t;mode=m;watched=CachedAdapter(address(0));}
 function read() external view returns(uint256,uint256){if(mode==1)revert StubFailure();if(mode==2){while(gasleft()>100){ } revert StubFailure();}uint256 f=value;if(address(watched)!=address(0)){uint256 cash=_drawCash();if(cash>anchor){uint256 consumed=cash-anchor+extraCashLoss;f=consumed<f?f-consumed:0;}}return(f,updated);}
}
contract FailingStub {fallback() external {revert StubFailure();}}
// PROTOTYPE: test-only history loader; cannot be used as the real recorder.
contract RecorderFixture is Recorder {
 address immutable boss;
 constructor(address s,address a,address b,address test) Recorder(s,a,b){boss=test;}
 function seed(uint256 f) external {if(msg.sender!=boss||lastAt!=0)revert FixtureOnly();uint256 h=block.timestamp/1 hours;require(h>=167);for(uint256 i;i<168;i++){uint256 k=h-i;history[k%168]=Sample(uint64(k+1),uint192(f));} _median(block.timestamp);last=f;lastAt=block.timestamp;}
 // PROTOTYPE: replace ONLY historical slots with labelled synthetic inputs (current hour is empty).
 // Used to vary a median without simulating seven days of separate calls. No signal or median assignment.
 function priorWindow(uint256 f) external {if(msg.sender!=boss)revert FixtureOnly();uint256 h=block.timestamp/1 hours;require(h>=167);delete history[h%168];for(uint256 i=1;i<168;i++){uint256 k=h-i;history[k%168]=Sample(uint64(k+1),uint192(f));}}
 function seedMixed(uint256 recent,uint256 older) external {if(msg.sender!=boss||lastAt!=0)revert FixtureOnly();uint256 h=block.timestamp/1 hours;require(h>=167);for(uint256 i;i<168;i++){uint256 k=h-i;history[k%168]=Sample(uint64(k+1),uint192(i<84?recent:older));}_median(block.timestamp);last=recent;lastAt=block.timestamp;}
 // PROTOTYPE: replay synthetic prior hourly reads through the identical transition function.
 function replay(uint256 f,uint256 start,uint256 n) external {if(msg.sender!=boss||n==0||n>24||start<=lastAt||start+(n-1)*1 hours>block.timestamp)revert FixtureOnly();for(uint256 i;i<n;i++)_recordAt(f,start+i*1 hours);}
}

// PROTOTYPE: only the mark read is doubled; deposits and payouts use the inherited ordinary route.
contract MainMarkDouble is MainAdapter {
 address immutable boss;bool public unread;
 constructor(address p,address s,address r,address b) MainAdapter(p,s,r){boss=b;}
 function setUnread(bool v) external {if(msg.sender!=boss)revert FixtureOnly();unread=v;}
 function _read() internal view override returns(bool,uint256,uint256){if(unread)return(false,0,0);return super._read();}
}
contract MainMarkBuilder {
 function main(address p,address s,address r,address b) external returns(MainMarkDouble){return new MainMarkDouble(p,s,r,b);}
}
