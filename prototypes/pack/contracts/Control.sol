// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Vault,Token,Adapter} from "../interfaces/Core.sol";
import {CachedAdapter,MainAdapter,EntryBlocked,HalfCap} from "./Adapters.sol";
import {Recorder} from "./Recorder.sol";
error NotInstaller(); error Locked(); error NotReady();
contract SeedLock { // no transfer, approval or redeem path; receiver only
 fallback() external {revert Locked();}
}
contract DepositGate {
 Vault public immutable vault; address immutable installer=msg.sender; address public immutable seed;
 bool public ready; CachedAdapter[] public adapters;
 constructor(address v,address s){vault=Vault(v);seed=s;}
 function install(address a) external {if(msg.sender!=installer||ready)revert NotInstaller();adapters.push(CachedAdapter(a));}
 function finish() external {if(msg.sender!=installer||ready)revert NotInstaller();ready=true;}
 function canSendShares(address who) external view returns(bool){return who!=seed;}
 function economic() public view returns(bool ok,uint256 value){value=Token(vault.asset()).balanceOf(address(vault));ok=true;for(uint256 i;i<adapters.length;i++){(bool valid,uint256 mark,)=adapters[i].live();if(!valid)ok=false;value+=mark;}}
 function tolerance(uint256 value) public pure returns(uint256){uint256 t=value/10_000;return t<10e6?t:10e6;}
 function canSendAssets(address) external view returns(bool){if(!ready)return false;(bool ok,uint256 real)=economic();uint256 book=vault._totalAssets();if(!ok)return false;uint256 diff=real>book?real-book:book-real;return diff<=tolerance(real)&&book+1<=vault.totalSupply()+vault.virtualShares();}
}
contract Controller {
 Vault public immutable vault; address immutable installer=msg.sender;
 MainAdapter public main; Recorder public recorder; bool public finished;
 constructor(address v){vault=Vault(v);}
 function bind(address a,address r) external {if(msg.sender!=installer||finished)revert NotInstaller();main=MainAdapter(a);recorder=Recorder(r);finished=true;}
 function setInitial(uint256 rate,address route) external {if(msg.sender!=installer||finished)revert NotInstaller();vault.setMaxRate(rate);vault.setLiquidityAdapterAndData(route,"");}
 function add(uint256 a) external {if(!finished||!recorder.canAdd())revert EntryBlocked();if(!main.entryAllowed(a))revert HalfCap();vault.allocate(address(main),"",a);}
 function reduce(uint256 a) external {vault.deallocate(address(main),"",a);}
 // R7: a confirmed exit stays pending until the ordinary route has paid the holding out.
 bool public exitUnresolved;
 function protect() external {
  recorder.tick();uint256 h=main.realAssets();(bool fOk,uint256 f)=main.cashReading();bool out=recorder.out();
  if(!fOk){
   if(out){
    // An unavailable payout must not roll back the recorder's confirmed signal.
    try main.ordinaryCapacity(h) returns(uint256 cash){if(cash!=0){try vault.deallocate(address(main),"",cash){}catch{}}}catch{}
    exitUnresolved=main.realAssets()!=0;
   }
   return;
  }
  uint256 x=out?h:(2*h>f?2*h-f:0);uint256 d=main.drawable();if(x>d)x=d;if(x!=0)vault.deallocate(address(main),"",x);exitUnresolved=out&&main.realAssets()!=0;
 }
 // PROTOTYPE: setup-only path for synthetic holdings, disabled by bind().
 function setupAllocate(address a,uint256 n) external {if(msg.sender!=installer||finished)revert NotInstaller();vault.allocate(a,"",n);}
}
