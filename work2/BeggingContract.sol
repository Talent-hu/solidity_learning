// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BeggingContract {
    // 合约所有者地址（可提现）
    address payable public owner;

    // 记录每个地址的捐赠金额
    mapping(address => uint256) public donations;
    // 存放所有捐赠者的地址
    address[] public donors;
    // 存放捐赠排行榜前三的地址
    address[3] public topDonors;

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner");
        _;
    }
    // 捐款开始时间
    uint256 private startTimeStamp;
    // 捐款结束时间
    uint256 private endTimeStamp;

    // 合约构造函数   初始化合约
    constructor(uint256 _duration) {
        owner = payable(msg.sender);
        startTimeStamp = block.timestamp;
        endTimeStamp = startTimeStamp + _duration;
    }

    event DonationReceived(address indexed donor, uint256 amount);

    /**
     * 捐赠函数，任何人都可以调用并发送以太币
     * @param donor 捐赠者地址
     * @param amount 捐赠金额
     */
    function donate(address donor, uint256 amount) external payable {
        // 捐款金额必须大于零
        require(amount > 0, "Donation must be greater than zero");
        // 捐赠时间必须在规定时间内
        require(block.timestamp <= endTimeStamp, "Donation period has ended");
        if (donations[donor] == 0) {
            donors.push(donor);
        }
        donations[donor] += amount;
        // 将捐赠金额转账给合约所有者
        address payable recipient  = payable(donor);
        recipient.transfer(amount);
        // 更新捐赠排行榜
        _topDonors();
        // 记录捐赠事件
        emit DonationReceived(donor, amount);
    }

    // 提现函数，仅合约所有者可调用
    function withdraw() public payable onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds to withdraw");
        owner.transfer(balance);
    }

    // 查询当前合约余额
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }

     // 查询某个地址的捐赠总额   
    function getDonation(address donor) external view returns (uint256) {
        return donations[donor];
    }


    event Received(address sender, uint amount);
    event FallbackCalled(address sender, uint amount, bytes data);

    receive() external payable {
        emit Received(msg.sender, msg.value);
    }

    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value, msg.data);
    }

    function getTopBalance(uint index) public view returns (uint256) {
        address topAddress =  donors[index];
        if (topAddress == address(0)) {
            return 0;
        }else {
            return donations[topAddress];
        }   
    }   

    function _topDonors() internal {
        // 内部逻辑更新 topDonors 数组
        address first = address(0);
        address second = address(0);
        address third = address(0);
        uint256 firstAmount = 0;
        uint256 secondAmount = 0;
        uint256 thirdAmount = 0;

        for (uint i = 0; i < donors.length; i++) {
            // 捐赠者地址
            address donor = donors[i];
            // 捐赠者对应的金额
            uint256 donationAmount = donations[donor];
            if (donationAmount > firstAmount) {
                third = second;
                second = first;
                first = donor;
                thirdAmount = secondAmount;
                secondAmount = firstAmount;
                firstAmount = donationAmount;
            } else if (donationAmount > secondAmount) {
                third = second;
                second = donor;
                thirdAmount = secondAmount;
                secondAmount = donationAmount;
            } else if (donationAmount > thirdAmount) {
                third = donor;
                thirdAmount = donationAmount;
            }
        }
        topDonors[0] = first;
        topDonors[1] = second;
        topDonors[2] = third;
    }
    
}
