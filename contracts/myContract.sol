// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.8.0 <0.9.0;

contract Message {
    string myMessage;  // Removed `public` (not needed for storage variables)

    function setMessage(string memory _message) public {
        myMessage = _message;
    }

    function getMessage() public view returns(string memory) {
        return myMessage;  // Fixed: return `myMessage`, not `memory`
    }
}