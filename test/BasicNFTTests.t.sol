// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {BasicNFTDeploy} from "../script/BasicNFTDeploy.s.sol";
import {OurNFT} from "../src/OurNFT.sol";

contract BasicNFTTests is Test {
    string private constant TOKEN_NAME = "OurNFT";
    string private constant TOKEN_SYMBOL = "ONFT";
    string private constant TOKEN_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    address private User = makeAddr("user");
    BasicNFTDeploy public basicNFTDeploy;
    OurNFT public ourNft;

    function setUp() external {
        basicNFTDeploy = new BasicNFTDeploy();
        ourNft = basicNFTDeploy.run();
    }

    function testNameCorrect() external view {
        string memory checkName = ourNft.name();
        assertEq(keccak256(abi.encodePacked(checkName)), keccak256(abi.encodePacked(TOKEN_NAME)));
    }

    // test symbol name of the NFT
    function testSymbolCorrect() external view {
        string memory checkSymbol = ourNft.symbol();
        assertEq(keccak256(abi.encodePacked(checkSymbol)), keccak256(abi.encodePacked(TOKEN_SYMBOL)));
    }

    // make tests for minting NFT
    function testMintAndHaveBalance() external {
        vm.prank(User);
        ourNft.mintNFT(TOKEN_URI);

        assertEq(ourNft.balanceOf(User), 1);
    }

    function testTokenURIbelongsToOwner() external {
        vm.prank(User);
        ourNft.mintNFT(TOKEN_URI);

        assertEq(ourNft.ownerOf(0), User);
        assertEq(keccak256(abi.encodePacked(ourNft.getTokenIdToUri(0))), keccak256(abi.encodePacked(TOKEN_URI)));
    }
}
