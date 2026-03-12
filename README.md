# NFT Minting DApp

A web3 project for minting NFTs on testnets, built with Solidity, Hardhat, Next.js, Wagmi, and RainbowKit.

## Prerequisites

- Node.js v16+
- MetaMask wallet
- Test ETH on Sepolia testnet
- Test MATIC on Polygon Mumbai testnet

## Getting Started

### 1. Clone the repository

```bash
git clone <repository-url>
cd leaf-
```

### 2. Install dependencies

```bash
npm install
```

### 3. Set up environment variables

Copy the `.env.example` file to `.env` and fill in the required values:

```bash
cp .env.example .env
```

You'll need:
- Infura API key for testnet RPC URLs
- Private key from your MetaMask wallet (for deployment)
- Etherscan/Polygonscan API keys (for contract verification)

### 4. Generate a wallet and get test tokens

#### Create a MetaMask wallet
1. Install MetaMask browser extension
2. Create a new wallet or import an existing one
3. Add Sepolia and Mumbai testnets to your MetaMask

#### Get test ETH for Sepolia
- [Sepolia Faucet](https://sepoliafaucet.com/)
- [Infura Sepolia Faucet](https://www.infura.io/faucet/sepolia)

#### Get test MATIC for Mumbai
- [Polygon Mumbai Faucet](https://faucet.polygon.technology/)

### 5. Deploy the smart contract

```bash
# Deploy to Sepolia
npx hardhat run scripts/deploy.js --network sepolia

# Deploy to Mumbai
npx hardhat run scripts/deploy.js --network mumbai
```

### 6. Verify the contract on Etherscan/Polygonscan

```bash
# Verify on Sepolia Etherscan
npx hardhat verify --network sepolia <contract-address>

# Verify on PolygonScan
npx hardhat verify --network mumbai <contract-address>
```

### 7. Run the frontend

```bash
# Install frontend dependencies
cd frontend
npm install

# Run the development server
npm run dev
```

### 8. Deploy to Vercel

1. Push your code to a GitHub repository
2. Connect your repository to Vercel
3. Deploy the frontend

## Project Structure

- `contracts/` - Smart contracts
- `scripts/` - Deployment scripts
- `test/` - Test files
- `frontend/` - Next.js frontend application

## Smart Contract Features

- ERC721 compliant
- Minting with price and supply limits
- Gas optimization
- Ownership management
- Withdrawal functionality

## Frontend Features

- Wallet connection via RainbowKit
- NFT minting interface
- Gas fee estimation
- Minting status notifications
- Responsive design

## License

MIT