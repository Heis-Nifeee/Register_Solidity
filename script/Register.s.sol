// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "../lib/forge-std/src/Script.sol";
import {Register} from "../src/Register.sol";

contract RegisterScript is Script {

    Register public register;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        register = new Register();

        vm.stopBroadcast();
    }
}
