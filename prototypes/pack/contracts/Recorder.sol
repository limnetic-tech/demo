// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Source} from "../interfaces/Core.sol";
error NotFounder(); error TooEarly(); error NoticePending(); error NoNotice(); error BadReading();
contract Recorder {
 Source public immutable source;
 address public immutable founder1; address public immutable founder2;
 struct Sample { uint64 hour; uint192 value; }
 Sample[168] internal history;
 uint256 public median; uint256 public medianAt; uint256 public count;
 uint256 public last; uint256 public lastAt; uint256 public lowAt;
 bool public out; uint256 public outAt; uint256 public barMedian;
 uint256 public recovery; uint256 public recoveryHour;
 uint256 public proposed; address public proposer; uint256 public readyAt; uint256 public barReferenceMedian;
 constructor(address s,address a,address b){source=Source(s);founder1=a;founder2=b;}
 function fresh() public view returns(bool){return lastAt!=0 && block.timestamp-lastAt<1 hours;}
 function canAdd() external view returns(bool){return !out && fresh() && count>=160 && lowAt==0;}
 function record() external { (uint256 f,)=source.read(); if(f>type(uint192).max) revert BadReading(); // F is live; lastAt records our observation, not a source update.
  _recordAt(f,block.timestamp); }
 // PROTOTYPE: internal clock argument supports synthetic history in scenarios only.
 function _recordAt(uint256 f,uint256 now_) internal {
  uint256 h=now_/1 hours; uint256 i=h%168;
  if(history[i].hour!=h+1) {history[i]=Sample(uint64(h+1),uint192(f)); _median(now_);}
  // Intra-hour confirmations do not overwrite the hourly series.
  last=f;lastAt=now_;
  if(out){
   if(f*3<=barMedian*2){recovery=0;recoveryHour=h+1;}
   else if(recoveryHour!=h+1){recovery=(recoveryHour==h?recovery:0)+1;recoveryHour=h+1;}
   if(recovery>=24){out=false;lowAt=0;recovery=0;readyAt=0;proposer=address(0);}
   return;
  }
  if(median==0)return;
  if(f*2<median){if(lowAt==0)lowAt=now_;else if(now_>=lowAt+5 minutes)_exit(now_);}
  else if(f*2>median)lowAt=0;
 }
 function _median(uint256 now_) internal {
  uint256[] memory a=new uint256[](168);uint256 n;uint256 h=now_/1 hours+1;
  for(uint256 i;i<168;i++){Sample memory s=history[i];if(s.hour!=0 && s.hour<=h && h-s.hour<168){a[n++]=s.value;}}
  count=n;if(n<160)return;
  uint256 hi=_select(a,n,n/2);median=n%2==1?hi:(_select(a,n,n/2-1)+hi)/2;medianAt=now_;
 }
 // PROTOTYPE: selection over at most 168 words; gas to be measured by harness.
 function _select(uint256[] memory a,uint256 n,uint256 k) internal pure returns(uint256){int256 l=0;int256 r=int256(n)-1;while(l<r){int256 i=l;int256 j=r;uint256 pivot=a[uint256((l+r)/2)];while(i<=j){while(a[uint256(i)]<pivot)i++;while(a[uint256(j)]>pivot)j--;if(i<=j){(a[uint256(i)],a[uint256(j)])=(a[uint256(j)],a[uint256(i)]);i++;j--;}}if(int256(k)<=j)r=j;else if(int256(k)>=i)l=i;else return a[k];}return a[k];}
 function tick() external {if(out)return; if((lowAt!=0 && block.timestamp>=lowAt+60 minutes)||(lastAt!=0 && block.timestamp>=lastAt+3 hours && last<median))_exit(block.timestamp);}
 function _exit(uint256 t) internal {out=true;outAt=t;barMedian=median;recovery=0;recoveryHour=0;}
 function proposeBar(uint256 b) external {if(msg.sender!=founder1&&msg.sender!=founder2)revert NotFounder();if(!out || block.timestamp<outAt+7 days)revert TooEarly();if(b==0)revert BadReading();if(proposer!=address(0))revert NoticePending();proposed=b;proposer=msg.sender;}
 function approveBar(uint256 b) external {if((msg.sender!=founder1&&msg.sender!=founder2)||msg.sender==proposer)revert NotFounder();if(proposer==address(0)||b!=proposed||readyAt!=0)revert NoNotice();barReferenceMedian=median;readyAt=block.timestamp+48 hours;}
 function applyBar() external {if(!out||readyAt==0)revert NoNotice();if(block.timestamp<readyAt)revert TooEarly();barMedian=proposed;recovery=0;recoveryHour=0;readyAt=0;proposer=address(0);}
}
