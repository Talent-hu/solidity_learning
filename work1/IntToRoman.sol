// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract IntToRoman {

    function uintToRoman(uint256 num) public pure returns (string memory) {
        // 列举出常见罗马数字
        string[13] memory symbols = ["M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"];
        // 列举出常见罗马数字对应的阿拉伯数字
        uint16[13] memory values = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

        string memory result;
        for (uint256 i = 0; i < 13; i++) {
            while (num >= values[i]) {
                num -= values[i];
                result = string(abi.encodePacked(result, symbols[i]));
            }
        }
        return result;
    }
}
