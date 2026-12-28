// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract notebook {
    string private note;
    uint256 public favoriteNumber;
    address public owner;

    constructor() {
        owner = msg.sender;
        note = "";
        favoriteNumber = 0;
    }

    event noted(address indexed _sender,string memory _note);
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can run this");
        _;
    }

    function write(string memory _text) public onlyOwner{
      note = text;
      emit noted(msg.sender,text)
    }

    function seeNote() public view returns(string memory) {
        return note;
    }

    function setFavoriteNum(uint256 x) public onlyOwner {
        favoriteNumber = x;
    }

    function addFavNum() public onlyOwner {
        favoriteNumber++;
    }

    function seeTheFavNum() public view returns(uint256) {
        return favoriteNumber;
    }
}