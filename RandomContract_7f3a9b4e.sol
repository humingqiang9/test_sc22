// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract_7f3a9b4e {
    address payable public owner;
    uint256 public contractBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that allows the contract to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        contractBalance += msg.value;
    }

    // Function to withdraw funds (only owner can withdraw)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = address(this).balance;
        contractBalance = 0;
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
    }

    // Function to check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    receive() external payable {
        contractBalance += msg.value;
    }

    // Fallback function
    fallback() external payable {
        contractBalance += msg.value;
    }
}