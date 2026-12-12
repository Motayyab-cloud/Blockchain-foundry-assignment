// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {MotayyabUSDV1, MotayyabUSDV2} from "../../src/tokens/MotayyabUSDV1.sol";

contract MotayyabUSDV1Test is Test {
    MotayyabUSDV1 private token;
    address private owner;

    function setUp() external {
        owner = address(this);
        MotayyabUSDV1 implementation = new MotayyabUSDV1();
        ERC1967Proxy proxy =
            new ERC1967Proxy(address(implementation), abi.encodeCall(MotayyabUSDV1.initialize, (100 ether)));
        token = MotayyabUSDV1(address(proxy));
    }

    function testUpgradePreservesBalanceAndAddsMintLimit() external {
        MotayyabUSDV2 implementationV2 = new MotayyabUSDV2();
        token.upgradeToAndCall(address(implementationV2), abi.encodeCall(MotayyabUSDV2.initializeV2, (1_000 ether)));

        MotayyabUSDV2 upgradedToken = MotayyabUSDV2(address(token));
        assertEq(upgradedToken.balanceOf(owner), 100 ether);
        upgradedToken.mint(owner, 100 ether);
        assertEq(upgradedToken.balanceOf(owner), 200 ether);
        assertEq(upgradedToken.version(), 2);
    }

    function testV2MintLimitReverts() external {
        MotayyabUSDV2 implementationV2 = new MotayyabUSDV2();
        token.upgradeToAndCall(address(implementationV2), abi.encodeCall(MotayyabUSDV2.initializeV2, (100 ether)));
        MotayyabUSDV2 upgradedToken = MotayyabUSDV2(address(token));
        vm.expectRevert("Mint limit exceeded");
        upgradedToken.mint(owner, 1 ether);
    }
}
