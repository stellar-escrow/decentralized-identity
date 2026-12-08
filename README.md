# Decentralized Identity

> A self-sovereign identity system allowing users to create and manage verifiable credentials on-chain.

## Overview

**Decentralized Identity** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- DID registry
- Verifiable credentials
- Attestation system
- Privacy-preserving

## Architecture

```
decentralized-identity/
├── contracts/           # Solidity smart contracts
│   └── DecentralizedIdentity.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── DecentralizedIdentity.test.js
├── .gitignore
├── hardhat.config.js
├── package.json
└── README.md
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Smart Contracts | Solidity ^0.8.20 |
| Development Framework | Hardhat |
| Frontend | HTML5, Ethers.js, Web3.js |
| Testing | Chai, Mocha |
| Network | Ethereum / EVM-compatible |

## Installation

```bash
git clone https://github.com/stellar-escrow/decentralized-identity.git
cd decentralized-identity
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `DecentralizedIdentity` is located in `contracts/DecentralizedIdentity.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [stellar-escrow](https://github.com/stellar-escrow)
- **Repository:** [decentralized-identity](https://github.com/stellar-escrow/decentralized-identity)

---

Built for the decentralized future.
