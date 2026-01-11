// SPDX-License-Identifier: MIT
pragma solidity ^0.8.10;

contract ReverseString {


    function reverseString(string memory str) public pure returns (string memory) {
        // 将输入的字符串转未字节数组
        bytes memory strBytes = bytes(str);
        // 获取字节数组的长度
        uint length = strBytes.length;
        // 特殊情况，反转还是自己
        if (length <=1 ) return str;
        bytes memory reversed = new bytes(length);
        for (uint i = 0; i < length; i++ ) {
            reversed[i] = strBytes[length - 1 - i];
        }
        return string(reversed);
    }
}
