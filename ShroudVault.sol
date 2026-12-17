
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ShroudVault {

    // Track each user's deposited ETH
    mapping(address => uint256) public balances;

    // Record deposits
    event Deposited(address indexed user, uint256 amount);

    // Record withdrawals
    event Withdrawn(address indexed user, uint256 amount);

    // Deposit ETH into the vault
    function deposit() public payable {
        require(msg.value > 0, "Deposit must be greater than zero");

        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    // Withdraw ETH from the vault
    function withdraw(uint256 amount) public {
        require(amount > 0, "Amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // Update balance before transferring ETH
        balances[msg.sender] -= amount;

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");

        emit Withdrawn(msg.sender, amount);
    }
}
