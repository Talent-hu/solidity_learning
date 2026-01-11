// SPDX-License-Identifier: MIT
pragma solidity ^0.8.10;

contract RomanToInt {

    // 罗马数字包含以下七种字符: I， V， X， L，C，D 和 M。
    //
    //字符          数值
    //I             1
    //V             5
    //X             10
    //L             50
    //C             100
    //D             500
    //M             1000

    // 转换函数
    function getRomanValue(bytes1 char) private pure returns (uint256) {
        if (char == 'I') return 1;
        if (char == 'V') return 5;
        if (char == 'X') return 10;
        if (char == 'L') return 50;
        if (char == 'C') return 100;
        if (char == 'D') return 500;
        if (char == 'M') return 1000;
        revert("Invalid Roman number character");
    }


    function romanToUint(string memory str) public pure returns (uint256) {
        bytes memory strBytes = bytes(str);
        uint length = strBytes.length;
        uint256 result = 0;
        for (uint i = 0; i < length; i++ ) {
            uint256 currentValue = getRomanValue(strBytes[i]);
            if (i < length - 1) {
                uint256 nextValue = getRomanValue(strBytes[i + 1]);
                if (currentValue < nextValue) {
                    result += nextValue - currentValue;
                    i++;
                }else {
                    result += currentValue;
                }
            }else {
                result += currentValue;
            }
        }
        return result;
    }

}
