# NFT Metadata for IPFS

This directory contains example NFT metadata files that need to be uploaded to IPFS using Pinata.

## How to Upload to Pinata

### 1. Sign up for Pinata
- Go to [Pinata](https://www.pinata.cloud/)
- Create a free account
- Verify your email address

### 2. Upload NFT Images
1. Log in to your Pinata account
2. Click on "Upload" in the navigation bar
3. Select "File" and upload your NFT images
4. After upload, copy the IPFS CID for each image

### 3. Update Metadata Files
1. Replace the `image` field in each metadata file with the actual IPFS CID of the corresponding image
2. Example: `"image": "ipfs://QmXYZ/nft-image-1.png"` should be replaced with `"image": "ipfs://ACTUAL_CID/nft-image-1.png"`

### 4. Upload Metadata Folder
1. In Pinata, click on "Upload" again
2. Select "Folder" and upload the entire `nft-metadata` folder
3. After upload, copy the IPFS CID for the folder

### 5. Update Smart Contract
1. Update the `tokenURI` function in `MyNFT.sol` to use the actual IPFS CID of the metadata folder
2. Example: `return string(abi.encodePacked("ipfs://QmXYZ/", uint2str(tokenId), ".json"));` should be replaced with `return string(abi.encodePacked("ipfs://ACTUAL_CID/", uint2str(tokenId), ".json"));`

## Metadata Structure

Each metadata file follows the ERC-721 metadata standard:

- `name`: The name of the NFT
- `description`: A description of the NFT
- `image`: The IPFS URI of the NFT image
- `attributes`: An array of traits for the NFT

## Example Files

- `1.json`: Example metadata for NFT #1
- `2.json`: Example metadata for NFT #2 (to be created)
- `3.json`: Example metadata for NFT #3 (to be created)

## Tips

- Use descriptive filenames for your images and metadata files
- Keep metadata files small to reduce gas costs
- Test your metadata by viewing it in a NFT marketplace like OpenSea
- Always backup your metadata and images