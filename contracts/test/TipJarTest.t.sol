// SPDX-License-Identifier MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {TipJar} from "../src/TipJar.sol";

contract TipJarTest is Test {
    TipJar jar;
    address owner = address(this);

    receive() external payable {}

    function setUp() public {
        jar = new TipJar();
    }

    function test_OwnerIsDeployer() public view {
        assertEq(jar.owner(), owner);
    }

    function test_InitialBalanceIsZero() public view {
        assertEq(jar.getBalance(), 0);
    }

    function test_TipIncreaseBalance() public {
        jar.tip{value: 1 ether}();
        assertEq(jar.getBalance(), 1 ether);
    }

    function test_TwoTipsAccumulate() public {
        jar.tip{value: 1 ether}();
        jar.tip{value: 1 ether}();
        assertEq(jar.getBalance(), 2 ether);
    }

    function test_WithdrawEmptiesContract() public {
        jar.tip{value: 1 ether}();
        jar.withdraw();
        assertEq(jar.getBalance(), 0);
    }

    function test_RevertWhen_NonOwnerWithdraws() public {
        address thief = address(0xABCD);
        vm.prank(thief);
        vm.expectRevert();
        jar.withdraw();
    }
}
