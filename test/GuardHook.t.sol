// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "forge-std/Test.sol";
import { GuardHook } from "../contracts/GuardHook.sol";
import { IHook } from "../contracts/interfaces/IHook.sol";

contract GuardHookTest is Test {
    GuardHook public hook;
    address public constant GOTCHIPUS = address(0x123);
    address public constant SCAMMER = address(0xBAD);

    function setUp() public {
        hook = new GuardHook(GOTCHIPUS);
        // Scammer ka risk score 90 (High Risk) set kar rahe hain
        hook.updateRiskScore(SCAMMER, 90);
    }

    function test_BlockScammer_ShouldRevert() public {
        IHook.HookParams memory params;
        params.caller = SCAMMER; 
        params.account = address(0xABC);
        
        // Hum Forge ko bata rahe hain ke ye transaction REVERT honi chahiye
        vm.expectRevert("SCAM ALERT: High risk history detected!");
        
        vm.prank(GOTCHIPUS); 
        hook.beforeExecute(params); 
    }
}
