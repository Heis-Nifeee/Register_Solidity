// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.28;

contract Register {
    struct studentInfo{
        string name ;
        uint256 age;
        bool present;
    }
    mapping(address => studentInfo) public students;
    mapping(address => bool) public isRegistered;

    function registerStudent(string  memory _name, uint256 _age) public {
        require (!isRegistered[msg.sender], "Already registered");
        students[msg.sender] = studentInfo(_name, _age, true);
        isRegistered[msg.sender] = true;    
        emit StudentRegistered(msg.sender, _name, _age);
    }

    event StudentRegistered(address indexed studentAddress, string name, uint256 age);
}