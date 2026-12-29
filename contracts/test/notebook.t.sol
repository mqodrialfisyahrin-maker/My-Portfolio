// SPDX-License-Identifier MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {notebook} from "../src/notebook.sol";

contract notebookTest is Test {
    notebook noteBook;

    function setUp() public {
        noteBook = new notebook();
    }

    function test_write() public {
        noteBook.write("Hello World");
        assertEq(noteBook.note(), "Hello World");
    }

    function test_Increment() public {
        noteBook.addFavNum();
        assertEq(noteBook.favoriteNumber(), 1);
    }

    function testFuzz_setFavNum(uint256 x) public {
        noteBook.setFavoriteNum(x);
        assertEq(noteBook.favoriteNumber(), x);
    }
}
