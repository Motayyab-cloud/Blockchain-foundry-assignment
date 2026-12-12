// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {MotayyabNFT} from "../../src/tokens/MotayyabNFT.sol";

contract MotayyabNFTTest is Test {
    MotayyabNFT private nft;
    address private owner;
    address private user;

    function setUp() external {
        owner = address(this);
        user = address(0x123);
        nft = new MotayyabNFT("ipfs://base/");
    }

    function testCollectionMetadata() external view {
        assertEq(nft.name(), "Motayyab");
        assertEq(nft.symbol(), "MOT");
    }

    function testMintAndTokenURI() external {
        nft.mint(user, 7);
        assertEq(nft.ownerOf(7), user);
        assertEq(nft.tokenURI(7), "ipfs://base/7");
    }

    function testDuplicateTokenReverts() external {
        nft.mint(user, 7);
        vm.expectRevert();
        nft.mint(user, 7);
    }

    function testUnauthorizedMintReverts() external {
        vm.prank(user);
        vm.expectRevert();
        nft.mint(user, 1);
    }

    function testTokenURIForMissingTokenReverts() external {
        vm.expectRevert();
        nft.tokenURI(99);
    }
}
