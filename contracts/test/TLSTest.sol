// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {TimeLockedSavings} from "../src/TimeLockedSavings.sol";

contract TLSTest is Test {
    TimeLockedSavings savings;
    address alice = address(0xA11CE);
    address bob = address(0xB0B);

    receive() external payable {}

    function setUp() public {
        savings = new TimeLockedSavings();
    }

    function test_InitialBalanceIsZero() public view {
        assertEq(savings.getBalance(alice), 0);
    }

    function test_DepositSetBalance() public {
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        
        savings.deposit{value: 1 ether}(1 days);
        assertEq(savings.getBalance(alice), 1 ether);
    }

    function test_DepositSetsUnlockTime() public {
        vm.deal(alice, 10 ether);

        uint256 expected = block.timestamp + 1 days;
        vm.prank(alice);

        savings.deposit{value: 1 ether}(1 days);
        assertEq(savings.getUnlockTime(alice), expected);
    }

    function test_WithdrawBeforeUnlockReverts() public {
        vm.deal(alice, 10 ether);
        vm.prank(alice);
        savings.deposit{value: 1 ether}(1 days);

        vm.prank(alice);
        vm.expectRevert("Failed, still locked");
        savings.withdraw(1 ether);
    }

    function test_WithdrawAfterUnlpck() public {
        vm.deal(bob, 10 ether);
        vm.prank(bob);
        savings.deposit{value: 2 ether}(1 days);
        
        vm.prank(bob);
        vm.warp(savings.getUnlockTime(bob) + 1 );
        savings.withdraw(2 ether);
        assertEq(savings.getBalance(bob), 0);
    }

    function test_WithdrawMoreThanBalanceReverts() public {
        vm.deal(bob, 10 ether);
        vm.prank(bob);
        savings.deposit{value: 1 ether}(1 days);

        vm.warp(savings.getUnlockTime(bob) + 1);

        vm.prank(bob);
        vm.expectRevert("Insufficient Balances!");
        savings.withdraw(2 ether);
        assertEq(savings.getBalance(bob), 1);
    }

    function test_BalanceAreSeparate() public {
        vm.deal(alice, 5 ether);
        vm.deal(bob, 5 ether);
       
        vm.prank(alice);
        savings.getBalance(alice);
        vm.prank(bob);
        savings.getBalance(bob);

    }

    function test_ExtendLockIncreaseTime() public {
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        savings.deposit{value: 1 ether}(1 days);

        uint256 before = savings.getUnlockTime(alice);

        vm.prank(alice);
        savings.extendLock(1 days);

        assertEq(savings.getUnlockTime(alice), before + 1 days);
    }
}