// SPDX-License-Identifier MIT
pragma solidity ^0.8.20;

contract SimpleScore {
    uint256 public score;

    function addScore(uint256 amount) external {
        score += amount;
    }

    function deductScore(uint256 amount) external {
        require(amount <= score, "Insufficient score");
        score -= amount;
    }

    function reset() external {
        score = 0;
    }

    function getScore() external view returns(uint256) {
        return score;
    }
}

            
