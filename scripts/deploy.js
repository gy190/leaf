const { ethers } = require('hardhat');

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log('Deploying contracts with the account:', deployer.address);

  const MyNFT = await ethers.getContractFactory('MyNFT');
  const myNFT = await MyNFT.deploy();

  console.log('MyNFT deployed to:', myNFT.address);
  console.log('Total supply:', await myNFT.totalSupply());
  console.log('Max supply:', await myNFT.maxSupply());
  console.log('Mint price:', await myNFT.mintPrice());
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });