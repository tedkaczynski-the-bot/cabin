// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/Cabin.sol";

contract DeployCabin is Script {
    function run() external returns (Cabin) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        vm.startBroadcast(deployerPrivateKey);
        
        Cabin cabin = new Cabin();
        
        vm.stopBroadcast();
        
        console.log("Cabin deployed to:", address(cabin));
        
        return cabin;
    }
}
