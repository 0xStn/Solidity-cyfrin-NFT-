// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract OurNFT is ERC721 {
    uint256 private s_tokenCounter;
    mapping(uint256 => string) private s_tokenIdToUri;

    constructor() ERC721("OurNFT", "ONFT") {
        s_tokenCounter = 0;
    }

    // this works by given a tokenUri, it will mint the NFT to the msg.sender
    // to asign the tokenId to the msg.sender as a owner of this NFT
    // later we can transfer the ownership to another address by transfer function
    function mintNFT(string memory tokenUri) public {
        s_tokenIdToUri[s_tokenCounter] = tokenUri;
        // mint the msg.sender (owner of the contract) the tokenId s_tokenCounter = 0 first time
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);

        return s_tokenIdToUri[tokenId];
    }

    function getTokenIdToUri(uint256 tokenId) external view returns (string memory) {
        return s_tokenIdToUri[tokenId];
    }
}
