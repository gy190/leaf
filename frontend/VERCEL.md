# Deploying to Vercel

This guide will walk you through the process of deploying your NFT minting DApp to Vercel.

## Prerequisites

- A GitHub account
- The frontend code pushed to a GitHub repository
- A Vercel account

## Steps to Deploy

### 1. Push Your Code to GitHub

1. Initialize a git repository in your project directory:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. Create a new repository on GitHub

3. Push your code to GitHub:
   ```bash
   git remote add origin <your-github-repo-url>
   git push -u origin main
   ```

### 2. Deploy to Vercel

1. Log in to your Vercel account at [vercel.com](https://vercel.com/)

2. Click on "Add New Project"

3. Import your GitHub repository

4. Configure your deployment settings:
   - Framework: Next.js
   - Root Directory: `frontend`
   - Build Command: `npm run build`
   - Output Directory: `frontend/.next`
   - Environment Variables: Add any necessary environment variables

5. Click "Deploy"

### 3. Configure Environment Variables

If you need to add environment variables to your Vercel deployment:

1. Go to your project settings in Vercel
2. Click on "Environment Variables"
3. Add the following variables if needed:
   - `NEXT_PUBLIC_WALLETCONNECT_PROJECT_ID`: Your WalletConnect project ID
   - `NEXT_PUBLIC_CONTRACT_ADDRESS`: Your deployed NFT contract address

### 4. Access Your Deployed App

Once the deployment is complete, Vercel will provide you with a URL to access your deployed application. It will look something like `https://your-project-name.vercel.app`.

### 5. Test Your DApp

1. Open the deployed URL in your browser
2. Connect your wallet
3. Try minting an NFT
4. Verify that all features work correctly

## Troubleshooting

### Common Issues

1. **Deployment Failed**: Check the build logs for error messages
2. **Wallet Connection Issues**: Ensure your WalletConnect project ID is correct
3. **Contract Interaction Issues**: Verify that your contract address is correct and the contract is deployed to the correct network

### Tips

- Always test your DApp locally before deploying
- Use the Vercel dashboard to monitor deployments and logs
- Consider setting up a custom domain for your DApp
- Enable automatic deployments for continuous integration