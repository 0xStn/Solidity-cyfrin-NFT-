// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract MoodNft is ERC721 {
    uint256 private s_tokenCounter;

    string private s_happyImageURI;
    string private s_sadImageURI;

    mapping(uint256 => Mood) private s_tokenIdToMood;

    enum Mood {
        HAPPY, //0
        SAD //1
    }

    constructor(
        string memory happySvgUri,
        string memory sadSvgUri
    ) ERC721("MoodNft", "MNFT") {
        s_tokenCounter = 0;
        s_happyImageURI = svgToImageURI(happySvgUri);
        s_sadImageURI = svgToImageURI(sadSvgUri);
    }

    // this works by given a tokenUri, it will mint the NFT to the msg.sender
    // who call the function he assign the tokenId to the msg.sender as a owner of this NFT
    // later we can transfer the ownership to another address by transfer function

    function mintNFT() external {
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToMood[s_tokenCounter] = Mood.HAPPY;
        s_tokenCounter++;
    }

    // flipMood of NFT onchain by the owner of the NFT
    // its like change NFT mood
    function flipMood(uint256 tokenId) external {
        address owner = ownerOf(tokenId);
        // checks if the msg.sender is the owner or approved to flip the mood
        _checkAuthorized(owner, msg.sender, tokenId);
        // if the mood is happy change it to sad
        // else change it to happy

        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            s_tokenIdToMood[tokenId] = Mood.SAD;
        } else {
            s_tokenIdToMood[tokenId] = Mood.HAPPY;
        }
    }

    function svgToImageURI(
        string memory svg
    ) public pure returns (string memory) {
        // prefix for svg image
        string memory baseURL = "data:image/svg+xml;base64,";
        // convert svg to base64
        string memory svgBase64Encoded = Base64.encode(
            bytes(string(abi.encodePacked(svg)))
        );
        // concatenate baseURL and svgBase64Encoded
        return string(abi.encodePacked(baseURL, svgBase64Encoded));
    }

    function tokenURI(
        uint256 tokenId
    ) public view override returns (string memory) {
        _requireOwned(tokenId);
        string memory imageURI = getImageUri(tokenId);
        // he gets the imageURI based on the mood of the tokenId
        // then we will return the json metadata with the imageURI
        // --> he goes to the function thats  make it ?
        return
            string(
                abi.encodePacked(
                    // used it as getter for the baseURI of json metadata
                    // from here we formatting the json metadata
                    _baseURI(),
                    Base64.encode(
                        bytes(
                            abi.encodePacked(
                                '{"name":"',
                                name(),
                                '", "description":"An NFT that reflects the mood of the owner", ',
                                '"attributes":[{"trait_type": "moodiness", "value": 100}], ',
                                '"image":"',
                                imageURI,
                                '"}'
                            )
                        )
                    )
                )
            );
    }

    function _baseURI() internal pure override returns (string memory) {
        return "data:application/json;base64,";
    }

    // that function checks mood first then return the imageURI based on the mood
    function getMood(uint256 tokenId) public view returns (Mood) {
        _requireOwned(tokenId);
        return s_tokenIdToMood[tokenId]; // Use the stored mood, not tokenId % 2
    }

    // Fix the getImageUri function to use the stored mood:
    function getImageUri(
        uint256 tokenId
    ) internal view returns (string memory) {
        Mood mood = s_tokenIdToMood[tokenId]; // Direct access instead of getMood()
        if (mood == Mood.HAPPY) {
            return s_happyImageURI;
        } else {
            return s_sadImageURI;
        }
    }
}
