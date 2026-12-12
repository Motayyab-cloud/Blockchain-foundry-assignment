// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {MotayyabUSD} from "../../src/tokens/MotayyabUSD.sol";

contract DeployMotayyabUSD is Script {
    function run() external {
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        vm.startBroadcast();
        new MotayyabUSD(initialSupply);
        vm.stopBroadcast();
    }
}
