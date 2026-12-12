// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {MotayyabUSDV1, MotayyabUSDV2} from "../../src/tokens/MotayyabUSDV1.sol";

contract DeployMotayyabUSDV1 is Script {
    function run() external {
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        vm.startBroadcast();
        MotayyabUSDV1 implementationV1 = new MotayyabUSDV1();
        new ERC1967Proxy(address(implementationV1), abi.encodeCall(MotayyabUSDV1.initialize, (initialSupply)));
        new MotayyabUSDV2();
        vm.stopBroadcast();
    }
}
