// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract BinarySearch {

    // 二分查找
    function binarySearch(int256[] memory sortedArray, int256  target)
    public pure returns (int256) {
        int256  left = 0;   // 左边第一个下标
        int256 right = int256(sortedArray.length) - 1; // 最右边坐标

        if (left < right) {
            int256 mid = left + (right - left) / 2;
            if (sortedArray[uint256(mid)] == target) {
                return mid;  // 找到目标下标
            } else if (sortedArray[uint256(mid)] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return -1; // 为找到
    }

}
