// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TipJar {
    address public owner;
    
    event Tipped(address indexed from, uint256 amount);
    event withdrawn(address indexed to, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can do this");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function tip() external payable {
        require(msg.value > 0, "insufficient value");
        emit Tipped(msg.sender,msg.value);
    }

    function withdraw() external onlyOwner {
         uint256 balance = address(this).balance;
         (bool ok, ) = owner.call{value: balance}("");
         require(ok, "Transfer gagal");
    }

    function getBalance() external view returns(uint256) {
        return address(this).balance;
    }
}