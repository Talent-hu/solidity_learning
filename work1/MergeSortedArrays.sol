// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

// 合并两个有序列表
contract MergeSortedArrays {

    function mergeSortedArray(uint[] memory arr1, uint[] memory arr2) public pure returns(uint[] memory) {
        uint len1 = arr1.length;
        uint len2 = arr2.length;
        uint[] memory result = new uint[](len1 + len2);

        uint i = 0;
        uint j = 0;
        uint k = 0;

        while (i < len1 && j < len2) {
            if (arr1[i] < arr2[j]) {
                result[k] = arr1[i];
                i++;
            }else if(arr1[i] > arr2[j]){
                result[k] = arr2[j];
                j++;
            }else {
                result[k] = arr1[i];
                result[k + 1] = arr2[j];
                i++;
                j++;
                k++;
            }
            k++;
        }

        return result;
    }


}
