// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {MotayyabToken} from "../../src/tokens/MotayyabToken.sol";

contract DeployMotayyabToken is Script {
    function run() external {
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        vm.startBroadcast();
        new MotayyabToken(initialSupply);
        vm.stopBroadcast();
    }
}
