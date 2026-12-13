// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/StakingContract.sol";

contract StakingContractTest is Test {
    StakingContract c;

    receive() external payable {}
    function setUp() public {
        c = new StakingContract();
    }

    function testStake() public {
        uint value = 10 ether;
        c.stake{value: value}();
        assert(c.totalStake() == value);
        assert(c.balanceOf(address(this)) == value);
    }
    function testStakeUser() public {
        vm.startPrank(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8);
        vm.deal(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8, 10 ether);
        uint value = 1 ether;
        c.stake{value: value}();
        assert(c.totalStake() == value);
        assert(c.balanceOf(address(this)) == value);
    }
    function test_RevertIf_NotPaid() public {
        vm.expectRevert();
        c.stake();
    }
    function testUnStake() public {
        uint value = 10 ether;
        // vm.startPrank(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8);
        // vm.deal(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8, value);
        c.stake{value: value}();
        c.unstake(5 ether);
        assert(c.totalStake() == 5 ether);
        assert(c.balanceOf(address(this)) == 5 ether);
    }
    function test_RevertIf_MoreUnstake() public {
        c.stake{value: 200}();
        vm.expectRevert();
        c.unstake(300);
    }
}
