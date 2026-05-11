// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Index {

    mapping(address => string) private greetings;

    // store greeting for THIS wallet
    function setGreeting(string memory _greeting) public {
        greetings[msg.sender] = _greeting;
    }

    // get greeting for THIS wallet
    function greet() public view returns (string memory) {
        string memory value = greetings[msg.sender];

        // default value if nothing set yet
        if (bytes(value).length == 0) {
            return "Hello, world";
        }

        return value;
    }
}