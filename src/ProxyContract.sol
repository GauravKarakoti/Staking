// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

contract Proxy {
    address implementation;
    constructor(address _implementation) {
        implementation = _implementation;
    }
    fallback() external payable {
        // Forward the call to the implementation contract
        (bool success, ) = implementation.delegatecall(msg.data);
        require(success, "Delegate Call Failed");
    }
}
 