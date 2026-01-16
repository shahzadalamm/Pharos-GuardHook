# Pharos GuardHook 🛡️

Detective Octopus logic to protect Pharos accounts from scammers on the **Pharos Atlantic Testnet**.

## Project Overview
This smart contract acts as a security layer (Hook) for Pharos accounts. It maintains a risk score for different addresses and blocks transactions from high-risk or known scammer addresses.

## Deployment Details
- **Network:** Pharos Atlantic Testnet
- **Chain ID:** 688689
- **Contract Address:** `0xdd6134202cf692b8dF78B603eb28230b3b392dD0`
- **Deployer Address:** `0x9add23709be2fCa79CF4869A38B63493f710f77F`

## Features
- **Real-time Risk Assessment:** Checks caller's risk score before execution.
- **Anti-Scam Protection:** Automatically reverts transactions if the risk score is above 80.
- **Updatable Security:** Admin can update risk scores as new threats are identified.

## How to Test
You can check the risk score of an address using `cast`:
```bash
cast call --rpc-url https://atlantic.dplabs-internal.com 0xdd6134202cf692b8dF78B603eb28230b3b392dD0 "riskScore(address)(uint256)" <ADDRESS>
```

