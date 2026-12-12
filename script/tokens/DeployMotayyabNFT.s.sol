// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {MotayyabNFT} from "../../src/tokens/MotayyabNFT.sol";

contract DeployMotayyabNFT is Script {
    function run() external {
        string memory baseURI = vm.envString("NFT_BASE_URI");
        vm.startBroadcast();
        new MotayyabNFT(baseURI);
        vm.stopBroadcast();
    }
}
