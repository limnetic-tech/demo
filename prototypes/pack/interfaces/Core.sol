// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;
// Minimal ABI excerpts, V: pinned vault-v2 2df6ca5626af55bc281c3823a46353b97f38b0f4,
// src/interfaces/IVaultV2.sol, IAdapter.sol, IGate.sol, IERC4626.sol,
// IERC20.sol, VaultV2Factory.sol. L: factory selector also in 05_TEMPLATE.
interface Token {
 function balanceOf(address) external view returns(uint256);
 function transfer(address,uint256) external returns(bool);
 function approve(address,uint256) external returns(bool);
 function transferFrom(address,address,uint256) external returns(bool);
}
interface Factory { function createVaultV2(address,address,bytes32) external returns(address); }
interface Vault {
 function owner() external view returns(address);
 function curator() external view returns(address);
 function asset() external view returns(address);
 function totalAssets() external view returns(uint256);
 function _totalAssets() external view returns(uint128);
 function firstTotalAssets() external view returns(uint256);
 function lastUpdate() external view returns(uint64);
 function maxRate() external view returns(uint64);
 function totalSupply() external view returns(uint256);
 function virtualShares() external view returns(uint256);
 function balanceOf(address) external view returns(uint256);
 function allowance(address,address) external view returns(uint256);
 function transfer(address,uint256) external returns(bool);
 function approve(address,uint256) external returns(bool);
 function deposit(uint256,address) external returns(uint256);
 function withdraw(uint256,address,address) external returns(uint256);
 function redeem(uint256,address,address) external returns(uint256);
 function previewDeposit(uint256) external view returns(uint256);
 function previewRedeem(uint256) external view returns(uint256);
 function previewWithdraw(uint256) external view returns(uint256);
 function setOwner(address) external;
 function setCurator(address) external;
 function submit(bytes memory) external;
 function setIsAllocator(address,bool) external;
 function isAllocator(address) external view returns(bool);
 function setSendAssetsGate(address) external;
 function setSendSharesGate(address) external;
 function sendAssetsGate() external view returns(address);
 function sendSharesGate() external view returns(address);
 function receiveAssetsGate() external view returns(address);
 function receiveSharesGate() external view returns(address);
 function canSendAssets(address) external view returns(bool);
 function addAdapter(address) external;
 function increaseAbsoluteCap(bytes memory,uint256) external;
 function increaseRelativeCap(bytes memory,uint256) external;
 function allocation(bytes32) external view returns(uint256);
 function setLiquidityAdapterAndData(address,bytes memory) external;
 function liquidityAdapter() external view returns(address);
 function liquidityData() external view returns(bytes memory);
 function setMaxRate(uint256) external;
 function setForceDeallocatePenalty(address,uint256) external;
 function forceDeallocatePenalty(address) external view returns(uint256);
 function performanceFee() external view returns(uint96);
 function managementFee() external view returns(uint96);
 function abdicate(bytes4) external;
 function abdicated(bytes4) external view returns(bool);
 function increaseTimelock(bytes4,uint256) external;
 function timelock(bytes4) external view returns(uint256);
 function allocate(address,bytes memory,uint256) external;
 function deallocate(address,bytes memory,uint256) external;
 function accrueInterest() external;
 function forceDeallocate(address,bytes memory,uint256,address) external returns(uint256);
 function multicall(bytes[] memory) external;
}
interface Adapter {
 function allocate(bytes memory,uint256,bytes4,address) external returns(bytes32[] memory,int256);
 function deallocate(bytes memory,uint256,bytes4,address) external returns(bytes32[] memory,int256);
 function realAssets() external view returns(uint256);
}
interface Source { function read() external view returns(uint256 value,uint256 updated); }
// V: pinned MorphoMarketV1AdapterV2.sol, expectedSupplyAssets(bytes32).
interface MarketAdapter { function expectedSupplyAssets(bytes32) external view returns(uint256); }
// U: minimal market ABI from Morpho Blue interface; verify deployed ABI before run.
interface Market {
 function market(bytes32) external view returns(uint128,uint128,uint128,uint128,uint128,uint128);
}
