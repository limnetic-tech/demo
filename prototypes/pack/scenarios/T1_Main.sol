// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Scenario} from "./Support.sol";
import {Vault,Token} from "../interfaces/Core.sol";
import {Addresses} from "../interfaces/Addresses.sol";
import {ReadingDouble,RecorderFixture} from "../contracts/Doubles.sol";
import {MainAdapter,MainCash,HalfCap,EntryBlocked} from "../contracts/Adapters.sol";
contract T1_Main is Scenario {
 Parts p;ReadingDouble s;RecorderFixture r;MainAdapter m;
 constructor(address x,address y) Scenario(x,y){}
 function step1() external {actors();(p,s,r,m)=mainSetup(1,4000e6);funds(a,p.v,1000e6);funds(b,p.v,400e6);(bool ok,)=dep(a,p.v,1000e6,address(a));yes("T1_enter",ok);yes("T1_at_cap",m.realAssets()<=2000e6&&m.realAssets()>=1999e6);emit Info("T1_mark",m.realAssets());}
 function step2() external {uint256 shares=Vault(Addresses.MAIN_VAULT).balanceOf(address(m));uint256 idle=USDG.balanceOf(address(p.v));uint256 alloc=p.v.allocation(m.id());(bool ok,)=dep(b,p.v,200e6,address(b));yes("T1_cap_deposit",ok);cmp("T1_no_new_shares",Vault(Addresses.MAIN_VAULT).balanceOf(address(m)),shares);cmp("T1_no_new_exposure",p.v.allocation(m.id()),alloc);cmp("T1_idle_credit",USDG.balanceOf(address(p.v)),idle+200e6);(bool addOk,bytes memory ret)=stranger.exec(address(p.c),abi.encodeCall(p.c.add,(100e6)));refused("T1_over_cap",addOk,ret,HalfCap.selector);uint256 bal=USDG.balanceOf(address(b));(ok,)=wd(b,p.v,100e6);yes("T1_idle_exit",ok);cmp("T1_no_charge",USDG.balanceOf(address(b))-bal,100e6);cmp("T1_main_unchanged",Vault(Addresses.MAIN_VAULT).balanceOf(address(m)),shares);}
 function step3() external {writeF(s,r,3500e6);uint256 h=m.realAssets();uint256 f=m.F();s.trackDraw(address(m),address(a),100e6);uint256 idle=USDG.balanceOf(address(p.v));uint256 bal=USDG.balanceOf(address(a));(bool ok,)=wd(a,p.v,idle+100e6);yes("T1_draw_exit",ok);cmp("T1_draw_paid",USDG.balanceOf(address(a))-bal,idle+100e6);uint256 newH=m.realAssets();uint256 drawn=h>newH?h-newH:0;yes("T1_trim_required",drawn+2>=2*h-f);uint256 postF=m.F();uint256 actualDrawn=USDG.balanceOf(address(p.v))+USDG.balanceOf(address(a))-idle-bal;emit Check("T1_cash_consumed",postF+actualDrawn+100e6==f,postF+actualDrawn+100e6,f,"fixture precondition; not a real-market proof");yes("T1_re_read_trim",actualDrawn+4>=2*h-f+100e6);yes("T1_half_after_draw",2*newH<=postF+4&&!m.capUnresolved());emit Info("T1_drawn",drawn);writeF(s,r,1000e6);}
 function step4() external {writeF(s,r,1000e6);yes("T1_signal",r.out());uint256 h=Vault(Addresses.MAIN_VAULT).balanceOf(address(m));uint256 idle=USDG.balanceOf(address(p.v));(bool ok,)=dep(b,p.v,100e6,address(b));yes("T1_blocked_deposit",ok);cmp("T1_blocked_idle",USDG.balanceOf(address(p.v)),idle+100e6);cmp("T1_blocked_exposure",Vault(Addresses.MAIN_VAULT).balanceOf(address(m)),h);bytes memory ret;(ok,ret)=stranger.exec(address(p.c),abi.encodeCall(p.c.add,(1e6)));refused("T1_signal_refusal",ok,ret,EntryBlocked.selector);}
}
