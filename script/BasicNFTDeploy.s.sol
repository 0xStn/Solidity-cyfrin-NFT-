// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {OurNFT} from "../src/OurNFT.sol";

contract BasicNFTDeploy is Script {
    function run() external returns (OurNFT) {
        vm.startBroadcast();
        OurNFT ourNft = new OurNFT();
        vm.stopBroadcast();
        return ourNft;
    }
}
