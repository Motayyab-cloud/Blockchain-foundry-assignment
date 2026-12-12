# Foundry Solidity Assignments

An educational collection of Solidity contracts, deployment scripts, and tests
built with [Foundry](https://book.getfoundry.sh/).

This project is based on an assignment originally authored by **M-Usaid1** and
later personalized by **Motayyab**. The personal branding and token metadata
have been updated; the assignment structure and contract behavior are retained.

## Requirements

- [Foundry](https://getfoundry.sh/) (`forge` and `anvil`)
- Initialized project dependencies under `lib/`

## Build and test

```sh
forge build
forge test
```

## Project contents

- **Basics:** Hello world, counter, and FundMe examples.
- **EVM:** Bank and storage proxy/logic examples.
- **Signatures:** EIP-191 and EIP-712 verification.
- **Tokens:** ERC-20, ERC-721, EIP-3009, WETH, and upgradeable token examples.
  The Motayyab ERC-20 and NFT collection use the name `Motayyab` and symbol
  `MOT`. `MotayyabUSD` is an educational example and is not backed by real USD.
- **Wallet:** A multi-signature wallet example.
- **Cross-chain:** Chainlink CCIP integration and a local CCIP simulation.

## Local deployment

Start a local node in one terminal:

```sh
anvil
```

In another terminal, set the deployment environment variables and run a script.
For example:

```sh
export RPC_URL=http://127.0.0.1:8545
export PRIVATE_KEY="YOUR_ANVIL_ACCOUNT_PRIVATE_KEY"
export INITIAL_SUPPLY=1000000000000000000000

forge script script/tokens/DeployMotayyabToken.s.sol:DeployMotayyabToken \
  --rpc-url "$RPC_URL" --private-key "$PRIVATE_KEY" --broadcast
```

The NFT deployment script also requires `NFT_BASE_URI`. Keep real private keys
out of source control; use a local `.env` file or another secure secret store.

Other deployment scripts are in `script/`, grouped by assignment topic.