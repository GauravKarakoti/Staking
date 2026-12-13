// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

contract StakingContract {
    mapping(address => uint) stakes;
    mapping(address => uint) unclaimedRewards;
    mapping(address => uint) lastUpdateTime;
    uint public totalStake;
    constructor() {

    }
    function stake() public payable {
        require(msg.value > 0);
        require(msg.value == msg.value);
        if(!lastUpdateTime[msg.sender]) {
            lastUpdateTime[msg.sender] = block.timestamp;
        } else {
            unclaimedRewards[msg.sender] += (block.timestamp - lastUpdateTime[msg.sender]) * stakes[msg.sender];
            lastUpdateTime[msg.sender] = block.timestamp;
        }
        stakes[msg.sender] += msg.value;
        totalStake += msg.value;
    }
    function unstake(uint _amount) public {
        require(stakes[msg.sender] >= _amount);
        unclaimedRewards[msg.sender] += (block.timestamp - lastUpdateTime[msg.sender]) * stakes[msg.sender];
        lastUpdateTime[msg.sender] = block.timestamp;
        payable(address(msg.sender)).transfer(_amount);
        totalStake -= _amount;
        stakes[msg.sender] -= _amount;
    }
    function getRewards(address _address) public view {
        uint currentReward = unclaimedRewards[_address];
        uint updateTime = lastUpdateTime[_address];
        uint newReward = (block.timestamp - updateTime) * stakes[_address];
        return currentReward + newReward;
    }
    function claimRewards() public {
        uint currentReward = unclaimedRewards[msg.sender];
        uint updateTime = lastUpdateTime[msg.sender];
        uint newReward = (block.timestamp - updateTime) * stakes[msg.sender];
        // transfer currentReward + newReward unclaimedRewards[msg.sender] tokens
        unclaimedRewards[msg.sender] = 0;
        lastUpdateTime[msg.sender] = block.timestamp;
    }
    function balanceOf(address _address) public view returns(uint) {
        return stakes[_address];
    }
}
 