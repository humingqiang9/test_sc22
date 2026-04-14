// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SimplePayable
 * @dev A simple smart contract with a payable function to accept Ether deposits.
 */
contract SimplePayable {
    // Address of the contract owner
    address public owner;
    
    // Mapping to track user balances
    mapping(address => uint256) public balances;
    
    // Event emitted when a deposit is made
    event Deposit(address indexed depositor, uint256 amount);
    
    // Event emitted when a withdrawal is made
    event Withdrawal(address indexed withdrawer, uint256 amount);
    
    /**
     * @dev Constructor sets the deployer as the owner
     */
    constructor() {
        owner = msg.sender;
    }
    
    /**
     * @dev Payable function to accept Ether deposits
     * Users can send Ether to this contract by calling this function
     */
    function deposit() external payable {
        require(msg.value > 0, "Must send Ether to deposit");
        
        // Update the sender's balance
        balances[msg.sender] += msg.value;
        
        // Emit deposit event
        emit Deposit(msg.sender, msg.value);
    }
    
    /**
     * @dev Fallback function to accept direct Ether transfers
     * This allows users to send Ether directly to the contract address
     */
    receive() external payable {
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
    
    /**
     * @dev Allows users to withdraw their deposited Ether
     */
    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        require(address(this).balance >= amount, "Contract has insufficient funds");
        
        // Update balance before transfer (reentrancy guard pattern)
        balances[msg.sender] -= amount;
        
        // Transfer Ether to the caller
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit Withdrawal(msg.sender, amount);
    }
    
    /**
     * @dev Returns the contract's total balance
     */
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
    
    /**
     * @dev Only owner can withdraw all funds (emergency function)
     */
    function emergencyWithdraw() external {
        require(msg.sender == owner, "Only owner can call this");
        
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "No funds to withdraw");
        
        (bool success, ) = owner.call{value: contractBalance}("");
        require(success, "Transfer failed");
    }
}
