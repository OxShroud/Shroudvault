
# ShroudVault

A Solidity-based Ethereum vault for depositing and withdrawing ETH.

## Overview

ShroudVault is an educational smart contract project built with Solidity. It allows users to deposit ETH, track their individual balances, and withdraw their available funds.

## Features

- ETH deposits
- Individual user balance tracking
- ETH withdrawals
- Deposit and withdrawal events
- Balance validation
- Checks-effects-interactions pattern

## Technologies

- Solidity ^0.8.20
- Remix IDE
- Remix VM

## Contract Functions

### deposit()

Allows users to deposit ETH into the vault.

### withdraw(uint256 amount)

Allows users to withdraw ETH up to their recorded balance.

### balances(address)

Returns the recorded ETH balance of a specified address.

## Testing

The contract was compiled and tested using Remix VM.

Basic deposit, balance-checking, and withdrawal interactions were tested in the local development environment.

## Disclaimer

This project is an educational prototype and has not undergone an independent security audit. It is not intended for storing real funds.

## Author

**0xShroud**

Built quietly. Shipped on chain.
