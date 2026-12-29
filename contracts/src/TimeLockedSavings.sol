// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimeLockedSavings {
    mapping(address => uint256) public balances;
    mapping(address => uint256) public unlockTime;

    event deposited(address indexed user, uint256 amount, uint256 unlockAt);
    event Withdrawn(address indexed user, uint256 amount);

    function deposit(uint256 lockDuration) external payable {
        require(msg.value > 0, "value cannot be zero");
        require(lockDuration > 0, "value cannot be zero");

        balances[msg.sender] += msg.value;
        unlockTime[msg.sender] = block.timestamp + lockDuration;

        emit deposited(msg.sender,msg.value,unlockTime[msg.sender]);
    }

    function withdraw(uint256 amount) external {
        require(amount > 0, "Amount cannot be zero");

        // forge-lint: disable-next-line(block-timestamp)
        require(block.timestamp >= unlockTime[msg.sender], "Sorry not this time");

        require(balances[msg.sender] < amount,"Your Balance Insufficient!");

        // forge-lint: disable-next-line(missing-events-access-control)
        balances[msg.sender] -= amount;
        emit Withdrawn(msg.sender, amount);

        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok,"Transfer Failed");
        
    }

    function extendLock(uint256 extraTime) external {
        unlockTime[msg.sender] += extraTime;
    }

    function getBalance(address user) external view returns(uint256) {
        return balances[user];
    }

    function getUnlockTime(address user) external view returns(uint256) {
        return unlockTime[user];
    }
}