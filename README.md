# Solidity-Cyfrin-NFT Project

A comprehensive NFT project featuring two distinct NFT implementations built with **Solidity**, **Foundry**, and **OpenZeppelin** standards. This project demonstrates both basic NFT functionality and advanced on-chain dynamic NFTs with mood-changing capabilities.

## 📋 Table of Contents

- [Project Overview](#project-overview)
- [NFT Contracts](#nft-contracts)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Usage](#usage)
- [Testing](#testing)
- [Deployment](#deployment)
- [Contract Interactions](#contract-interactions)
- [Project Structure](#project-structure)
- [Contributing](#contributing)

## 🎯 Project Overview

This project contains two distinct NFT implementations:

1. **OurNFT** - A basic ERC721 NFT with IPFS metadata support
2. **MoodNft** - An advanced on-chain NFT that dynamically changes between happy and sad states

Both contracts demonstrate different approaches to NFT development, from simple IPFS-based metadata to fully on-chain SVG generation.

## 🖼️ NFT Contracts

### OurNFT Contract

A straightforward ERC721 implementation that allows minting NFTs with custom IPFS metadata URIs.

**Key Features:**
- Standard ERC721 functionality
- Custom metadata URI support
- Sequential token ID generation
- Owner-based minting

**Main Functions:**
```solidity
function mintNFT(string memory tokenUri) public
function tokenURI(uint256 tokenId) public view returns (string memory)
function getTokenIdToUri(uint256 tokenId) external view returns (string memory)
```

### MoodNft Contract

An innovative on-chain NFT that generates dynamic metadata and images based on the token's mood state.

**Key Features:**
- Fully on-chain metadata generation
- Dynamic SVG images stored on-chain
- Mood flipping functionality (Happy ↔ Sad)
- Base64 encoded SVG images
- Owner-controlled mood changes

**Main Functions:**
```solidity
function mintNFT() external
function flipMood(uint256 tokenId) external
function getMood(uint256 tokenId) public view returns (Mood)
function svgToImageURI(string memory svg) public pure returns (string memory)
```

## ⭐ Features

- **Dual NFT Implementations**: Basic IPFS and advanced on-chain approaches
- **Comprehensive Testing**: Full test suite with Foundry
- **Automated Deployment**: Scripts for both local and testnet deployment
- **Contract Interactions**: Programmatic interaction scripts
- **Professional Structure**: Clean, modular, and well-documented codebase
- **OpenZeppelin Integration**: Industry-standard security and functionality

## 🛠️ Prerequisites

Before running this project, ensure you have:

- [Foundry](https://book.getfoundry.sh/getting-started/installation) installed
- [Git](https://git-scm.com/downloads) installed
- Basic understanding of Solidity and smart contracts
- An Ethereum wallet (MetaMask recommended)
- Access to an Ethereum testnet (Sepolia recommended)

## 📦 Installation

1. **Clone the repository:**
```bash
git clone https://github.com/0xStn/Solidity-cyfrin-NFT-.git
cd Solidity-cyfrin-NFT-
```

2. **Install dependencies:**
```bash
forge install
```

3. **Build the project:**
```bash
forge build
```

## 🚀 Usage

### Local Development

**Start a local blockchain:**
```bash
anvil
```

**Deploy contracts locally:**
```bash
# Deploy OurNFT
forge script script/BasicNFTDeploy.s.sol --rpc-url http://localhost:8545 --broadcast --private-key YOUR_PRIVATE_KEY

# Deploy MoodNft
forge script script/DeployMoodNft.s.sol --rpc-url http://localhost:8545 --broadcast --private-key YOUR_PRIVATE_KEY
```

### Environment Setup

Create a `.env` file in the root directory:
```env
SEPOLIA_RPC_URL=your_sepolia_rpc_url
PRIVATE_KEY=your_private_key
ETHERSCAN_API_KEY=your_etherscan_api_key
```

## 🧪 Testing

Run the comprehensive test suite:

```bash
# Run all tests
forge test

# Run tests with verbosity
forge test -vv

# Run specific test file
forge test --match-path test/BasicNFTTests.t.sol

# Generate coverage report
forge coverage
```

**Test Files:**
- `BasicNFTTests.t.sol` - Tests for OurNFT contract
- `MoodNft.t.sol` - Tests for MoodNft contract
- `DeployMoodNft.t.sol` - Deployment testing
- `MoodNftIntegrationTest.t.sol` - Integration tests

## 🌐 Deployment

### Deploy to Sepolia Testnet

**Deploy OurNFT:**
```bash
forge script script/BasicNFTDeploy.s.sol --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvv
```

**Deploy MoodNft:**
```bash
forge script script/DeployMoodNft.s.sol --rpc-url $SEPOLIA_RPC_URL --broadcast --verify -vvvv
```

### Verify Contracts

Contracts are automatically verified during deployment with the `--verify` flag. Manual verification:

```bash
forge verify-contract <CONTRACT_ADDRESS> <CONTRACT_NAME> --etherscan-api-key $ETHERSCAN_API_KEY
```

## 🔗 Contract Interactions

After deployment, use the interaction script to mint NFTs:

```bash
forge script script/Interactions.s.sol --rpc-url $SEPOLIA_RPC_URL --broadcast
```

**The interaction script:**
- Automatically finds the most recently deployed contract
- Mints an NFT with predefined metadata
- Demonstrates programmatic contract interaction

## 📁 Project Structure

```
├── src/
│   ├── OurNFT.sol          # Basic NFT implementation
│   └── MoodNft.sol         # Dynamic mood NFT implementation
├── script/
│   ├── BasicNFTDeploy.s.sol    # OurNFT deployment script
│   ├── DeployMoodNft.s.sol     # MoodNft deployment script
│   └── Interactions.s.sol      # Contract interaction script
├── test/
│   ├── BasicNFTTests.t.sol        # OurNFT tests
│   ├── MoodNft.t.sol             # MoodNft tests
│   ├── DeployMoodNft.t.sol       # Deployment tests
│   └── MoodNftIntegrationTest.t.sol # Integration tests
├── img/
│   ├── happy.svg           # Happy mood SVG
│   ├── sad.svg            # Sad mood SVG
│   └── ...                # Other image assets
├── lib/                   # Dependencies (OpenZeppelin, Foundry)
├── foundry.toml          # Foundry configuration
└── README.md             # This file
```

## 🎨 NFT Metadata Examples

### OurNFT
Uses IPFS for metadata storage:
```json
{
  "name": "PUG",
  "description": "An adorable pug NFT",
  "image": "ipfs://...",
  "attributes": [...]
}
```

### MoodNft
Generates on-chain metadata:
```json
{
  "name": "MoodNft",
  "description": "An NFT that reflects the mood of the owner",
  "attributes": [{"trait_type": "moodiness", "value": 100}],
  "image": "data:image/svg+xml;base64,..."
}
```

## 🔧 Advanced Features

### MoodNft Mood Flipping
```solidity
// Flip between HAPPY and SAD moods
moodNft.flipMood(tokenId);

// Check current mood
MoodNft.Mood currentMood = moodNft.getMood(tokenId);
```

### SVG to Base64 Conversion
```solidity
string memory imageURI = moodNft.svgToImageURI(svgString);
```

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📚 Learning Resources

- [OpenZeppelin ERC721 Documentation](https://docs.openzeppelin.com/contracts/4.x/erc721)
- [Foundry Book](https://book.getfoundry.sh/)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [NFT Standards (EIP-721)](https://eips.ethereum.org/EIPS/eip-721)

## 🎯 Next Steps

- Implement Dutch auction minting
- Add staking functionality
- Create marketplace integration
- Add governance features
- Implement cross-chain compatibility

---

**Built with ❤️ using Solidity, Foundry, and OpenZeppelin**
