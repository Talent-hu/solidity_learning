// SPDX-License-Identifier: MIT
pragma solidity ^0.8.10;

//一个mapping来存储候选人的得票数
//一个vote函数，允许用户投票给某个候选人
//一个getVotes函数，返回某个候选人的得票数
//一个resetVotes函数，重置所有候选人的得票数
contract Voting {
    // 定义一个mapping来统计候选人的票数
    mapping(address => uint256) public candidateToVotes;

    // 存放所有的候选人
    address [] private candidateAddressList;

    // 定义一个mapping统计投票人，防止重复投票
    mapping(address => bool) private voterExist;

    // 存放所有的投票者
    address[] private userAddressList;

    function addVoter(address voterAddress) public {
        candidateAddressList.push(voterAddress);
    }

    // 定义vote函数，用来投票给某个候选人
    function vote(address userAddress) public {
        address currentUserAddress = msg.sender;
        require(!voterExist[currentUserAddress], "You have already voted, please do not vote again.");
        // 记录有效投票
        voterExist[currentUserAddress] = true;
        candidateToVotes[userAddress] += 1;
        userAddressList.push(currentUserAddress);
    }

    // 获取某个候选人的投票
    function getVotes(address  userAddress) public view returns (uint256) {
        return candidateToVotes[userAddress];
    }

    // 重置所有候选人投票
    function resetVotes() public {
        // 重置候选人映射
        uint size = candidateAddressList.length;
        for (uint i = 0; i < size; i ++) {
            candidateToVotes[candidateAddressList[i]] = 0;
        }

        // 重置投票者映射
        uint userSize = userAddressList.length;
        for (uint i =0; i < userSize; i++) {
            voterExist[userAddressList[i]] = false;
        }
    }

}
