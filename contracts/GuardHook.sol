// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import { BeforeExecuteHook } from "./base/BaseHook.sol";
import { IHook } from "./interfaces/IHook.sol";

contract GuardHook is BeforeExecuteHook {
    // Har address ka risk score (0 = Safe, 100 = Scammer)
    mapping(address => uint256) public riskScore;

    constructor(address _gotchipus) BeforeExecuteHook(_gotchipus) {}

    function _beforeExecute(IHook.HookParams calldata params) internal view override {
        // Step 1: Check Payment Amount (Anti-Scam Logic)
        if (params.value > 50 ether) {
            revert("Suspicious high-value transaction!");
        }

        // Step 2: Risk History Check
        require(riskScore[params.caller] < 80, "SCAM ALERT: High risk history detected!");
    }

    function updateRiskScore(address _account, uint256 _score) external {
        riskScore[_account] = _score;
    }
}
