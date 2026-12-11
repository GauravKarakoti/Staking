// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/Contract.sol";

contract StakingTestContract is Test {
    StakingContract c;

    receive() external payable {}
    function setUp() public {
        c = new StakingContract();
    }

    function testStake() public {
        uint value = 10 ether;
        c.stake{value: value}(value);
        assert(c.totalStake() == value);
    }
    function testFailStake() public {
        uint value = 10 ether;
        c.stake(value);
        assert(c.totalStake() == value);
    }
    function testUnStake() public {
        uint value = 10 ether;
        // vm.startPrank(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8);
        // vm.deal(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8, value);
        c.stake{value: value}(value);
        c.unstake(value);
        assert(c.totalStake() == 0);
    }
}
