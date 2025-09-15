// SPDX-License-Identifier: MIT
// this script used to interact easly and programmatically withdeployed contract
// like minting an NFT after deployment
// we will use foundry devops to get the most recent deployment address of our contract
// to mint it in current contract address

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {OurNFT} from "../src/OurNFT.sol";
import {console} from "forge-std/console.sol";
import {DevOpsTools} from "../lib/foundry-devops/src/DevOpsTools.sol";

contract Interactions is Script {
    string public constant TOKENURI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function run() external {
        // get latest deployed contract address
        address mostRecentDeployedContract = DevOpsTools.get_most_recent_deployment("OurNFT", block.chainid);
        console.log("OurNFT address:", mostRecentDeployedContract);
        mintNftOnContract(mostRecentDeployedContract);
    }

    function mintNftOnContract(address contractAddress) public {
        vm.startBroadcast();
        OurNFT nft = OurNFT(contractAddress);
        nft.mintNFT(TOKENURI);
        vm.stopBroadcast();
    }
}
