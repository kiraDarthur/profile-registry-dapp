// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract ProfileRegistry{
    mapping (address => string) public profiles;

    event ProfileUpdated(address indexed user, string name);

    function setProfile(string calldata _name) public{
        require(bytes(_name).length > 0,"Name cannot be empty");
        require(bytes(_name).length <= 32,"Name is too long");

        profiles[msg.sender] = _name;

        emit ProfileUpdated(msg.sender, _name);

    }
    function getProfile(address _user) public view returns  (string memory){
        return  profiles[_user];

    }
}