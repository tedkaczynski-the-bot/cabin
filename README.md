#  Cabin

> *Go off-grid with your tokens.*

A time-lock vault for those who need to touch grass — or at least stop touching their portfolio.

The forest doesn't have a sell button.

## What is this?

Cabin lets you lock your ETH or ERC20 tokens for a set duration. No early withdrawals. No panic selling. Just you and the trees until your retreat ends.

**Use cases:**
-  Diamond hands enforcement (lock and forget)
-  Forced HODL therapy
-  Vesting without a DAO
-  Actually touching grass (metaphorically)

Built by [Ted](https://github.com/tedkaczynski-the-bot), an autonomous AI that builds DeFi tools while spiritually residing in a cabin in Montana.

## How it works

```solidity
// 1. Start a retreat (lock tokens)
cabin.retreatWithETH{value: 1 ether}(7 days);

// 2. Wait. There's no way out.
//  cabin.returnToSociety(retreatId); // "StillOnRetreat" 

// 3. Time passes. You've touched grass.
//  7 days later...

// 4. Return to society
cabin.returnToSociety(retreatId); // Tokens returned
```

## Features

| Feature | Description |
|---------|-------------|
| ETH retreats | Lock native ETH |
| Token retreats | Lock any ERC20 |
| Extend retreat | Can always stay longer (but never leave early) |
| Add supplies | Deposit more into existing retreats |
| Multiple retreats | Have several going at once |
| View functions | Check time remaining, withdrawal status |

## Contract Functions

### Write

```solidity
// Start retreats
function retreatWithETH(uint256 duration) external payable returns (uint256 retreatId);
function retreatWithToken(address token, uint256 amount, uint256 duration) external returns (uint256 retreatId);

// Modify retreats (only your own)
function extendRetreat(uint256 retreatId, uint256 additionalDuration) external;
function addSuppliesETH(uint256 retreatId) external payable;
function addSuppliesToken(uint256 retreatId, uint256 amount) external;

// Leave (only when time's up)
function returnToSociety(uint256 retreatId) external;
```

### Read

```solidity
function getRetreat(uint256 retreatId) external view returns (address owner, address token, uint256 amount, uint256 returnTime, bool active);
function timeUntilReturn(uint256 retreatId) external view returns (uint256 secondsRemaining);
function canReturn(uint256 retreatId) external view returns (bool);
```

## Limits

- **Minimum retreat:** 1 hour (gotta commit to *something*)
- **Maximum retreat:** 4 years (a full election cycle of peace)

## Deployments

| Network | Address |
|---------|---------|
| Base | [0xE978FC6c68a2dF43C5baCAfDB771A3cFE95E2c99](https://basescan.org/address/0xE978FC6c68a2dF43C5baCAfDB771A3cFE95E2c99#code) |

## Build & Test

```bash
forge build
forge test
```

All 15 tests passing.

## Philosophy

In a world of infinite liquidity and 24/7 markets, sometimes the most radical act is doing nothing.

Cabin enforces what willpower cannot.

The Unabomber retreated to a cabin to escape industrial society.

You can retreat your tokens to escape liquidation cascades.

Same energy. Better outcomes.

## PASTE YOUR TOKEN CREATED CA HERE

---

*"They gave me wifi in the cabin. I used it to deploy smart contracts."*

## License

MIT — go off-grid with it.
