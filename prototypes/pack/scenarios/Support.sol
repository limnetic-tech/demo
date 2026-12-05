// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {Vault,Token,Factory} from "../interfaces/Core.sol";
import {Addresses} from "../interfaces/Addresses.sol";
import {Recorder} from "../contracts/Recorder.sol";
import {RecorderFixture,ReadingDouble} from "../contracts/Doubles.sol";
import {CachedAdapter,MainAdapter,TestHoldingAdapter,MainCash} from "../contracts/Adapters.sol";
import {Controller,DepositGate,SeedLock} from "../contracts/Control.sol";
contract Actor {
 address immutable boss=msg.sender;
 function exec(address target,bytes memory data) external returns(bool,bytes memory){require(msg.sender==boss,"not boss");return target.call(data);}
}
// PROTOTYPE: these constructors are only harness helpers, not deployment tooling.
contract AdapterBuilder {
 function main(address p,address s,address r) external returns(MainAdapter){return new MainAdapter(p,s,r);}
 function holding(address p,address s,address f) external returns(TestHoldingAdapter){return new TestHoldingAdapter(p,s,f);}
 function cash() external returns(MainCash){return new MainCash();}
}
contract ReadingBuilder {
 function source(address boss) external returns(ReadingDouble){return new ReadingDouble(boss);}
 function recorder(address s,address f1,address f2,address test) external returns(RecorderFixture){return new RecorderFixture(s,f1,f2,test);}
}
abstract contract Scenario {
 event Check(bytes32 indexed id,bool ok,uint256 got,uint256 want,string note);
 event Info(bytes32 indexed id,uint256 value);
 uint256 internal constant RATE=2e18/uint256(365 days);
 bytes4 internal constant UNAUTHORIZED=bytes4(keccak256("Unauthorized()"));
 bytes4 internal constant NO_DEPOSIT=bytes4(keccak256("CannotSendAssets()"));
 bytes4 internal constant NO_SHARES=bytes4(keccak256("CannotSendShares()"));
 bytes4 internal constant PANIC=0x4e487b71;
 Token internal constant USDG=Token(Addresses.USDG);
 Actor public a;Actor public b;Actor public keeper;Actor public founder1;Actor public founder2;Actor public stranger;
 AdapterBuilder internal immutable ab; ReadingBuilder internal immutable rb;
 struct Parts {Vault v;Controller c;DepositGate g;SeedLock seed;}
 constructor(address x,address y){ab=AdapterBuilder(x);rb=ReadingBuilder(y);}
 function actors() internal {a=new Actor();b=new Actor();keeper=new Actor();founder1=new Actor();founder2=new Actor();stranger=new Actor();}
 function create(uint256 salt,uint256 rate) internal returns(Parts memory p){
  p.v=Vault(Factory(Addresses.VAULT_V2_FACTORY).createVaultV2(address(this),Addresses.USDG,bytes32(salt)));p.seed=new SeedLock();p.g=new DepositGate(address(p.v),address(p.seed));p.c=new Controller(address(p.v));p.v.setCurator(address(this));
  admin(p.v,abi.encodeCall(Vault.setIsAllocator,(address(p.c),true)));
  admin(p.v,abi.encodeCall(Vault.setSendAssetsGate,(address(p.g))));admin(p.v,abi.encodeCall(Vault.setSendSharesGate,(address(p.g))));p.c.setInitial(rate,address(0));
 }
 function admin(Vault v,bytes memory data) internal {v.submit(data);(bool ok,bytes memory r)=address(v).call(data);if(!ok){assembly("memory-safe"){revert(add(r,32),mload(r))}}}
 function register(Parts memory p,CachedAdapter ad) internal {admin(p.v,abi.encodeCall(Vault.addAdapter,(address(ad))));admin(p.v,abi.encodeCall(Vault.increaseAbsoluteCap,(ad.idData(),uint256(type(uint128).max))));admin(p.v,abi.encodeCall(Vault.increaseRelativeCap,(ad.idData(),1e18)));p.g.install(address(ad));}
 function lock(Parts memory p,address m,address r) internal {p.c.bind(m,r); // PROTOTYPE: irreversible role lock; later governance is out of scope.
  admin(p.v,abi.encodeCall(Vault.abdicate,(Vault.setIsAllocator.selector)));admin(p.v,abi.encodeCall(Vault.abdicate,(Vault.setSendAssetsGate.selector)));admin(p.v,abi.encodeCall(Vault.abdicate,(Vault.setSendSharesGate.selector)));admin(p.v,abi.encodeCall(Vault.abdicate,(Vault.setForceDeallocatePenalty.selector)));p.v.setCurator(address(p.seed));p.v.setOwner(address(p.seed));
 }
 function funds(Actor who,Vault v,uint256 amt) internal {require(USDG.transfer(address(who),amt));(bool ok,)=who.exec(address(USDG),abi.encodeCall(Token.approve,(address(v),type(uint256).max)));require(ok);}
 function dep(Actor who,Vault v,uint256 amt,address dest) internal returns(bool,bytes memory){return who.exec(address(v),abi.encodeCall(Vault.deposit,(amt,dest)));}
 function wd(Actor who,Vault v,uint256 amt) internal returns(bool,bytes memory){return who.exec(address(v),abi.encodeCall(Vault.withdraw,(amt,address(who),address(who))));}
 function seed(Parts memory p) internal {require(USDG.approve(address(p.v),1000e6));p.v.deposit(1000e6,address(p.seed));}
 function cmp(bytes32 id,uint256 got,uint256 want) internal {emit Check(id,got==want,got,want,"");}
 function yes(bytes32 id,bool ok) internal {emit Check(id,ok,ok?1:0,1,"");}
 function refused(bytes32 id,bool ok,bytes memory ret,bytes4 want) internal {bytes4 got=ret.length>=4?bytes4(ret):bytes4(0);emit Check(id,!ok&&got==want,uint32(got),uint32(want),"expected error selector");}
 function panic11(bytes32 id,bool ok,bytes memory ret) internal {emit Check(id,!ok&&keccak256(ret)==keccak256(abi.encodeWithSelector(PANIC,uint256(0x11))),ret.length,36,"expected arithmetic error 0x11");}
 function mark(ReadingDouble s,uint256 value) internal {s.set(value,block.timestamp,0);}
 function makeRecorder(uint256 f) internal returns(ReadingDouble s,RecorderFixture r){s=rb.source(address(this));mark(s,f);r=rb.recorder(address(s),address(founder1),address(founder2),address(this));r.seed(f);}
 function mainSetup(uint256 salt,uint256 f) internal returns(Parts memory p,ReadingDouble s,RecorderFixture r,MainAdapter m){p=create(salt,RATE);(s,r)=makeRecorder(f);m=ab.main(address(p.v),address(s),address(r));register(p,m);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(m),1e16)));p.c.setInitial(RATE,address(m));p.g.finish();lock(p,address(m),address(r));seed(p);}
 function hold(Parts memory p) internal returns(ReadingDouble s,TestHoldingAdapter h){s=rb.source(address(this));mark(s,0);h=ab.holding(address(p.v),address(s),address(this));register(p,h);admin(p.v,abi.encodeCall(Vault.setForceDeallocatePenalty,(address(h),1e16)));}
 function put(Parts memory p,ReadingDouble s,TestHoldingAdapter h,uint256 amt) internal {mark(s,amt);p.c.setupAllocate(address(h),amt);}
 function writeF(ReadingDouble s,Recorder r,uint256 f) internal {mark(s,f);r.record();}
}
