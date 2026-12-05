// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {Recorder,NotFounder,TooEarly,NoNotice} from "../contracts/Recorder.sol";
contract T6e_Bar is Scenario {
 ReadingDouble s;RecorderFixture r;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(s,r)=makeRecorder(100000e6);writeF(s,r,40000e6);}
 function step2() external {writeF(s,r,40000e6);yes("T6e_out",r.out());(bool ok,bytes memory ret)=founder1.exec(address(r),abi.encodeCall(Recorder.proposeBar,(30000e6)));refused("T6e_before_7d",ok,ret,TooEarly.selector);}
 function step3() external {cmp("T6e_7d_elapsed",block.timestamp-r.outAt(),7 days-1);(bool ok,bytes memory ret)=founder1.exec(address(r),abi.encodeCall(Recorder.proposeBar,(30000e6)));refused("T6e_7d_minus_one",ok,ret,TooEarly.selector);}
 function step4() external {r.priorWindow(100000e6);writeF(s,r,100000e6);cmp("T6e_7d_exact",block.timestamp-r.outAt(),7 days);cmp("T6e_not_lowered",r.barMedian(),100000e6);(bool ok,bytes memory ret)=stranger.exec(address(r),abi.encodeCall(Recorder.proposeBar,(30000e6)));refused("T6e_not_founder",ok,ret,NotFounder.selector);(ok,)=founder1.exec(address(r),abi.encodeCall(Recorder.proposeBar,(30000e6)));yes("T6e_proposed",ok);(ok,ret)=founder1.exec(address(r),abi.encodeCall(Recorder.approveBar,(30000e6)));refused("T6e_two_founders",ok,ret,NotFounder.selector);(ok,ret)=stranger.exec(address(r),abi.encodeCall(Recorder.applyBar,()));refused("T6e_not_approved",ok,ret,NoNotice.selector);(ok,)=founder2.exec(address(r),abi.encodeCall(Recorder.approveBar,(30000e6)));yes("T6e_approved",ok);cmp("T6e_notice_reference",r.barReferenceMedian(),100000e6);emit Info("T6e_reference_median",r.median());}
 function step5() external {r.priorWindow(60000e6);writeF(s,r,60000e6);cmp("T6e_median_changed",r.median(),60000e6);(bool ok,bytes memory ret)=stranger.exec(address(r),abi.encodeCall(Recorder.applyBar,()));refused("T6e_early_notice",ok,ret,TooEarly.selector);cmp("T6e_old_bar",r.barMedian(),100000e6);}
 function step6() external {r.applyBar();cmp("T6e_new_bar",r.barMedian(),30000e6);cmp("T6e_reference_fixed",r.barReferenceMedian(),100000e6);yes("T6e_not_immediate_entry",r.out());}
}
