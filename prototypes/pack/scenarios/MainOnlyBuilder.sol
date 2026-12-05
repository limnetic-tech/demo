// PROTOTYPE FOR TESTS. NOT FOR DEPLOYMENT.
// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.28;
import {MainAdapter} from "../contracts/Adapters.sol";
// U: same selector and implementation as AdapterBuilder.main, without unused creation code.
contract MainOnlyBuilder {function main(address p,address s,address r) external returns(MainAdapter){return new MainAdapter(p,s,r);}}
