// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/Coin.sol";

contract CoinTest is Test {
    CoinContract coin;
    function setUp() public {
        coin = new CoinContract(address(this));
    }
    function testInitialSupply() public view {
        assert(coin.totalSupply() == 0);
    }
    function test_RevertIf_WrongAddress() public {
        vm.startPrank(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8);
        vm.expectRevert();
        coin.mint(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8, 10);
    }
    function testMint() public {
        coin.mint(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8, 10);
        assert(coin.balanceOf(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8) == 10);
    }
    function testChangeStakingContract() public {
        coin.updateStakingContract(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8);
        vm.startPrank(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8);
        coin.mint(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8, 10);
        assert(coin.balanceOf(0xeB4F0Cb1644FA1f6dd01Aa2F7c49099d2267F3A8) == 10);
    }
}
