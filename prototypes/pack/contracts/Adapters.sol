// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Token,Vault,Adapter,Source,Market,MarketAdapter} from "../interfaces/Core.sol";
import {Addresses} from "../interfaces/Addresses.sol";
import {Recorder} from "./Recorder.sol";
error OnlyVault(); error EntryBlocked(); error HalfCap(); error InsufficientCash(); error BadMark(); error AccrueFirst(); error OrdinaryCash(); error Floor99(); error ChangedValue(); error NoAmount(); error CashPayable(); error CashUnavailable();

// PROTOTYPE: this lens is specific to the read USDe route; a route change blocks it.
contract MainCash is Source {
 function read() external view returns(uint256,uint256){
  Vault m=Vault(Addresses.MAIN_VAULT);
  require(m.liquidityAdapter()==Addresses.MAIN_VAULT_ADAPTER,"route changed");
  bytes memory d=m.liquidityData();
  require(d.length==160 && keccak256(d)==keccak256(abi.encode(Addresses.USDG,Addresses.USDE,Addresses.ORACLE_USDE,Addresses.IRM,Addresses.LLTV)),"route data changed");
  bytes32 id=keccak256(d);
  (uint128 supply,,uint128 borrow,,,)=Market(Addresses.MORPHO).market(id);
  uint256 cash=supply>borrow?uint256(supply)-borrow:0;
  uint256 claim=MarketAdapter(Addresses.MAIN_VAULT_ADAPTER).expectedSupplyAssets(id);
  uint256 balance=Token(Addresses.USDG).balanceOf(Addresses.MORPHO);
  cash=_boundedCash(cash,claim,balance);
  // Live chain read: no upstream update time; zero denotes no such timestamp.
  return(Token(Addresses.USDG).balanceOf(Addresses.MAIN_VAULT)+cash,0);
 }
 function _boundedCash(uint256 cash,uint256 claim,uint256 balance) internal pure returns(uint256){if(cash>claim)cash=claim;if(cash>balance)cash=balance;return cash;}
}
abstract contract CachedAdapter is Adapter {
 Vault public immutable parent; Token public immutable token;
 uint256 public lastGood; uint256 public goodAt; uint256 public refreshedAt; bool public hasGood;
 constructor(address p){parent=Vault(p);token=Token(parent.asset());require(token.approve(p,type(uint256).max));}
 function _read() internal view virtual returns(bool,uint256,uint256);
 function isLiveRead() public pure virtual returns(bool){return false;}
 function live() public view returns(bool ok,uint256 value,uint256 t){(ok,value,t)=_read();if(!isLiveRead())ok=ok&&t<=block.timestamp&&block.timestamp-t<1 hours;}
 function _beforeRefresh() internal virtual {}
 function refresh() public returns(bool){(bool ok,uint256 v,uint256 t)=live();if(ok){_beforeRefresh();lastGood=v;goodAt=isLiveRead()?block.timestamp:t;refreshedAt=block.timestamp;hasGood=true;}return ok;} // goodAt for live reads is the cache observation time, not a source timestamp.
 function realAssets() public view virtual returns(uint256){(bool ok,uint256 v,)=live();if(ok)return v;return !hasGood?0:(block.timestamp-goodAt<72 hours?lastGood:lastGood*80/100);}
 function age() external view returns(uint256){return hasGood?block.timestamp-goodAt:type(uint256).max;}
 function idData() public view returns(bytes memory){return abi.encode("prototype",address(this));}
 function id() public view returns(bytes32){return keccak256(idData());}
 function _delta(uint256 newValue) internal view returns(bytes32[] memory ids,int256 delta){uint256 old=parent.allocation(id());if(old==0&&newValue==0)return(new bytes32[](0),0);ids=new bytes32[](1);ids[0]=id();delta=int256(newValue)-int256(old);}
 function _paid(uint256 value) internal virtual {lastGood=lastGood>value?lastGood-value:0;} // no renewal of timestamp
 modifier onlyVault(){if(msg.sender!=address(parent))revert OnlyVault();_;}
}
contract MainAdapter is CachedAdapter {
 Vault public immutable main=Vault(Addresses.MAIN_VAULT); Source public immutable cashSource; Recorder public immutable recorder; bool public capUnresolved;
 constructor(address p,address s,address r) CachedAdapter(p){cashSource=Source(s);recorder=Recorder(r);require(token.approve(address(main),type(uint256).max));}
 function isLiveRead() public pure override returns(bool){return true;}
 function _read() internal view virtual override returns(bool,uint256,uint256){
  (bool balanceOk,bytes memory balanceData)=address(main).staticcall{gas:60000}(abi.encodeCall(Vault.balanceOf,(address(this))));if(!balanceOk||balanceData.length!=32)return(false,0,0);uint256 shares=abi.decode(balanceData,(uint256));if(shares==0)return(true,0,0);
  // PROTOTYPE: main core has no separate source timestamp for each underlying market.
  (bool ok,bytes memory data)=address(main).staticcall{gas:400000}(abi.encodeCall(Vault.previewRedeem,(shares)));
  if(!ok||data.length!=32)return(false,0,0);return(true,abi.decode(data,(uint256)),0);
 }
 // A failed F observation is not evidence of zero cash. F() is only a display/trim compatibility view.
 function cashReading() public view returns(bool,uint256){(bool ok,bytes memory data)=address(cashSource).staticcall{gas:400000}(abi.encodeCall(Source.read,()));if(!ok||data.length!=64)return(false,0);(uint256 f,)=abi.decode(data,(uint256,uint256));return(true,f);}
 function F() public view returns(uint256){(,uint256 f)=cashReading();return f;}
 function drawable() public view returns(uint256){uint256 h=realAssets();uint256 f=F();return h<f?h:f;}
 function entryAllowed(uint256 a) public view returns(bool){(bool ok,,)=live();(bool fOk,uint256 f)=cashReading();return ok&&fOk&&recorder.canAdd()&&realAssets()+a<=f/2;}
 // PROTOTYPE: a self-call tests an ordinary payout and reverts to undo every change.
 // No caller supplies a recipient. A successful probe and a failed withdrawal have distinct results.
 function probeOrdinaryPayment(uint256 amount) external {if(msg.sender!=address(this))revert OnlyVault();try main.withdraw(amount,address(this),address(this)) returns(uint256){revert CashPayable();}catch{revert CashUnavailable();}}
 function _canPay(uint256 amount) internal returns(bool){
  try this.probeOrdinaryPayment(amount){revert BadMark();}catch(bytes memory reason){if(reason.length!=4)revert BadMark();if(bytes4(reason)==CashPayable.selector)return true;if(bytes4(reason)==CashUnavailable.selector)return false;revert BadMark();}
 }
 // R7/R9: exact atom capacity within the requested amount. A failed F is not a zero F.
 // A readable F still caps the ordinary route; a failed read delegates to actual main withdrawals.
 function ordinaryCapacity(uint256 limit) public returns(uint256){
  (bool fOk,uint256 f)=cashReading();if(fOk&&f<limit)limit=f;
  if(limit==0||main.balanceOf(address(this))==0)return 0;
  (bool markOk,uint256 h,)=live();if(markOk&&h<limit)limit=h;
  if(limit==0)return 0;if(_canPay(limit))return limit;if(limit==1)return 0;
  // Idle is only a hint, not a claim that an ordinary withdrawal is possible.
  uint256 lo=token.balanceOf(address(main));if(lo>=limit)lo=limit-1;
  if(lo!=0&&_canPay(lo)){if(!_canPay(lo+1))return lo;}else{if(!_canPay(1))return 0;lo=1;}
  // Only a proven payable lower bound is returned. At most 48 midpoint probes per call.
  uint256 hi=limit;for(uint256 i;i<48&&hi-lo>1;i++){uint256 mid=lo+(hi-lo)/2;if(_canPay(mid))lo=mid;else hi=mid;}return lo;
 }
 function hasOrdinaryCash() external returns(bool){return ordinaryCapacity(1)!=0;}
 function allocate(bytes memory,uint256 a,bytes4 sig,address) external onlyVault returns(bytes32[] memory,int256){
  bool explicitMove=sig==Vault.allocate.selector;
  if(!entryAllowed(a)){if(explicitMove){if(!recorder.canAdd())revert EntryBlocked();revert HalfCap();}require(token.transfer(address(parent),a));return(new bytes32[](0),0);}
  try main.deposit(a,address(this)) returns(uint256 shares){if(a>0&&shares==0)revert BadMark();}catch{if(explicitMove)revert EntryBlocked();require(token.transfer(address(parent),a));return(new bytes32[](0),0);}
  if(!refresh())revert BadMark();if(lastGood>F()/2)revert HalfCap();return _delta(lastGood);
 }
 function deallocate(bytes memory,uint256 a,bytes4 sig,address) external onlyVault returns(bytes32[] memory,int256){
  if(sig==Vault.forceDeallocate.selector)revert OrdinaryCash(); // PROTOTYPE: main has only its ordinary route in this order.
  uint256 h=realAssets();(bool fOk,uint256 f)=cashReading();uint256 x=a;
  // The ordinary route itself decides whether it can pay when the lens cannot answer.
  if(!fOk){if(a!=0){main.withdraw(a,address(this),address(this));_paid(a);}uint256 postValue=realAssets();capUnresolved=postValue!=0;return _delta(postValue);}
  if(a>drawable())revert InsufficientCash();
  uint256 trim=2*h>f?2*h-f:0;if(trim>x)x=trim;
  if(x>drawable())x=drawable();
  if(x!=0){main.withdraw(x,address(this),address(this));_paid(x);if(x>a)require(token.transfer(address(parent),x-a));}
  // Re-read actual F after drawing. Try a further reduction if the new cash bound changed.
  uint256 post=realAssets();uint256 postF=F();if(2*post>postF){uint256 extra=2*post-postF;uint256 available=drawable();if(extra>available)extra=available;if(extra!=0){try main.withdraw(extra,address(this),address(this)) returns(uint256){_paid(extra);require(token.transfer(address(parent),extra));}catch{}}}capUnresolved=2*realAssets()>F();
  // Do not renew an old timestamp on payout; use new live mark for allocation, not for cache.
  return _delta(realAssets());
 }
}
// PROTOTYPE: synthetic holding. Real USDG held here; no trade or real market modification.
contract TestHoldingAdapter is CachedAdapter {
 Source public immutable source;address public immutable fixture;uint256 public saleLoss; // parts per million of pre-sale value
 constructor(address p,address s,address f) CachedAdapter(p){source=Source(s);fixture=f;}
 function setLoss(uint256 v) external {require(msg.sender==fixture);saleLoss=v;}
 // PROTOTYPE: fix an earlier refreshed holding mark before native accrual, once in this transaction.
 // The slot is local to this adapter; no other holding or the aggregate book sets it.
 bytes32 private constant FORCE_MARK=keccak256("p05.prototype.force.mark");
 bytes32 private constant FORCE_SET=keccak256("p05.prototype.force.set");
 function fixedForceValue() public view returns(bool fixed_,uint256 value){bytes32 a=FORCE_SET;bytes32 b=FORCE_MARK;assembly ("memory-safe"){fixed_:=tload(a) value:=tload(b)}}
 // R8: preserve the preceding second's refresh even if any caller refreshes repeatedly now.
 uint256 public earlierGood;uint256 public earlierAt;
 function _beforeRefresh() internal override {if(hasGood&&refreshedAt<block.timestamp){earlierGood=lastGood;earlierAt=refreshedAt;}}
 // An actual sale debits both records without renewing either date.
 function _paid(uint256 value) internal override {super._paid(value);earlierGood=earlierGood>value?earlierGood-value:0;}
 function fixForceValue() external {
  if(parent.firstTotalAssets()!=0)revert AccrueFirst();(bool fixed_,)=fixedForceValue();if(fixed_)revert ChangedValue();
  (bool ok,uint256 v,)=live();uint256 at=refreshedAt;uint256 prior=lastGood;if(at==block.timestamp){at=earlierAt;prior=earlierGood;}
  if(!ok||!hasGood||at==0||at>=block.timestamp||block.timestamp-at>=1 hours||v!=prior)revert ChangedValue();
  bytes32 a=FORCE_SET;bytes32 b=FORCE_MARK;assembly ("memory-safe"){tstore(a,1) tstore(b,prior)}
 }
 function _read() internal view override returns(bool,uint256,uint256){(bool ok,bytes memory d)=address(source).staticcall{gas:60000}(abi.encodeCall(Source.read,()));if(!ok||d.length!=64)return(false,0,0);(uint256 v,uint256 t)=abi.decode(d,(uint256,uint256));return(true,v>disposed?v-disposed:0,t);}
 // PROTOTYPE: input fixture is set to the resulting holding value before allocation.
 function allocate(bytes memory,uint256,bytes4,address) external onlyVault returns(bytes32[] memory,int256){if(!refresh())revert BadMark();return _delta(lastGood);}
 function deallocate(bytes memory,uint256 a,bytes4 sig,address) external onlyVault returns(bytes32[] memory,int256){
  if(sig!=Vault.forceDeallocate.selector)revert EntryBlocked();
  if(a==0)revert NoAmount();
  if(parent.firstTotalAssets()==0)revert AccrueFirst();
  if(token.balanceOf(address(parent))!=0)revert OrdinaryCash();
  if(parent.liquidityAdapter()!=address(0) && MainAdapter(parent.liquidityAdapter()).hasOrdinaryCash())revert OrdinaryCash();
  (bool ok,uint256 v,)=live();(bool fixed_,uint256 fixedValue)=fixedForceValue();if(!ok||!fixed_||v!=fixedValue)revert ChangedValue();
  // For requested proceeds a, consume ceil(a/(1-loss)); charge uses actual proceeds.
  if(saleLoss>10_000)revert Floor99();uint256 sold=(a*1_000_000+(1_000_000-saleLoss)-1)/(1_000_000-saleLoss);
  if(sold>v||sold>token.balanceOf(address(this)))revert InsufficientCash();
  if(a*100<sold*99)revert Floor99();
  uint256 cost=sold-a;if(cost!=0)require(token.transfer(fixture,cost));
  // Fixture source must be adjusted to post-sale value within this call.
  // Synthetic adapter deducts sold assets from the source's gross mark.
  disposed+=sold;_paid(sold);bytes32 slot=FORCE_SET;bytes32 valueSlot=FORCE_MARK;assembly ("memory-safe"){tstore(slot,0) tstore(valueSlot,0)}return _delta(v-sold);
 }
 uint256 public disposed;
 function liveNet() external view returns(uint256){return realAssets();}
}
