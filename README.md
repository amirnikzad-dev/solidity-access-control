# Solidity Access Control Demo

A minimal smart contract built while learning Foundry and the EVM.

## What it does

`Owner.sol` demonstrates how to restrict functions to a specific account:

- The `constructor` sets the `owner` state variable to the address that deployed the contract (`msg.sender`).
- The `onlyOwner` modifier uses `require` to check that the caller is the owner.
- The `changeOwner(address)` function is protected by the `onlyOwner` modifier.

## What I learned

- How `msg.sender` identifies the caller of a function.
- How constructors run exactly once during deployment.
- How to write and use custom modifiers (`onlyOwner`) to control access.
- How to use Foundry's `vm.prank` and `vm.expectRevert` cheatcodes to simulate different users and test for failed transactions.

## How to run

Compile and test:

    forge build
    forge test -vv