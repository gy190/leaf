import { useState } from 'react';
import { ConnectButton } from '@rainbow-me/rainbowkit';
import { useAccount, useContractWrite, usePrepareContractWrite, useWaitForTransaction } from 'wagmi';
import { abi } from './abi/MyNFT';

const contractAddress = 'YOUR_CONTRACT_ADDRESS';

function App() {
  const { isConnected } = useAccount();
  const [minting, setMinting] = useState(false);
  const [mintStatus, setMintStatus] = useState('');

  const { config } = usePrepareContractWrite({
    address: contractAddress,
    abi: abi,
    functionName: 'mint',
    value: BigInt(1000000000000000), // 0.001 ETH
  });

  const { data, write } = useContractWrite(config);

  const { isLoading, isSuccess } = useWaitForTransaction({
    hash: data?.hash,
  });

  const handleMint = () => {
    setMinting(true);
    setMintStatus('Transaction pending...');
    write?.();
  };

  if (isSuccess) {
    setMintStatus('NFT minted successfully!');
    setMinting(false);
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-purple-900 via-indigo-900 to-blue-900 text-white flex flex-col items-center justify-center p-4">
      <header className="w-full max-w-4xl flex justify-between items-center mb-12">
        <h1 className="text-4xl font-bold">NFT Minting DApp</h1>
        <ConnectButton />
      </header>

      <main className="w-full max-w-4xl bg-white/10 backdrop-blur-lg rounded-2xl p-8 shadow-xl">
        <section className="text-center mb-8">
          <h2 className="text-3xl font-semibold mb-4">Mint Your NFT</h2>
          <p className="text-lg text-gray-300 mb-6">
            Join our exclusive NFT collection. Limited supply of 1000 tokens.
          </p>
          <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div className="bg-white/5 p-4 rounded-xl">
              <h3 className="text-xl font-medium mb-2">Price</h3>
              <p className="text-2xl font-bold">0.001 ETH</p>
            </div>
            <div className="bg-white/5 p-4 rounded-xl">
              <h3 className="text-xl font-medium mb-2">Total Supply</h3>
              <p className="text-2xl font-bold">1000</p>
            </div>
            <div className="bg-white/5 p-4 rounded-xl">
              <h3 className="text-xl font-medium mb-2">Status</h3>
              <p className="text-2xl font-bold">Open</p>
            </div>
          </div>
        </section>

        <section className="text-center">
          {isConnected ? (
            <button
              onClick={handleMint}
              disabled={minting || isLoading}
              className="px-8 py-4 bg-gradient-to-r from-purple-600 to-blue-500 rounded-full text-lg font-semibold hover:from-purple-700 hover:to-blue-600 transition-all duration-300 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              {minting || isLoading ? 'Minting...' : 'Mint NFT'}
            </button>
          ) : (
            <p className="text-xl text-gray-300">
              Please connect your wallet to mint an NFT
            </p>
          )}
          
          {mintStatus && (
            <p className={`mt-4 text-lg ${isSuccess ? 'text-green-400' : 'text-yellow-400'}`}>
              {mintStatus}
            </p>
          )}
        </section>
      </main>

      <footer className="w-full max-w-4xl mt-12 text-center text-gray-400">
        <p>© 2026 NFT Minting DApp. All rights reserved.</p>
      </footer>
    </div>
  );
}

export default App;