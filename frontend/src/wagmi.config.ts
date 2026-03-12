import { getDefaultConfig } from '@rainbow-me/rainbowkit';
import { sepolia, polygonMumbai } from 'wagmi/chains';

export const config = getDefaultConfig({
  appName: 'NFT Minting DApp',
  projectId: 'YOUR_WALLETCONNECT_PROJECT_ID',
  chains: [sepolia, polygonMumbai],
  ssr: true,
});