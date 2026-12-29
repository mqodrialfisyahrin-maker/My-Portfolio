// SPDX-License-Identifier MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {SimpleScore} from "../src/SimpleScore.sol";

contract SimpleScoreTest is Test {
    SimpleScore game;

    function setUp() public {
        game = new SimpleScore();
    }

    function test_InitialScoreIsZero() public view {
        assertEq(game.score(), 0);
    }

    function test_AddPoints() public {
        game.addScore(10);
        assertEq(game.score(), 10);
    }

    function test_AddPointsTwice() public {
        game.addScore(10);
        game.addScore(5);

        assertEq(game.score(), 15);
    }

    function test_DeductPoints() public {
        game.addScore(10);
        game.deductScore(5);
        assertEq(game.score(), 5);
    }

    function test_ResetScore() public {
        game.addScore(10);
        game.reset();
        assertEq(game.score(), 0);
    }
}
