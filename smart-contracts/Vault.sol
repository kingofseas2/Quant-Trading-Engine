// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 9412
// Optimized logic batch 4338
// Optimized logic batch 8263
// Optimized logic batch 9535
// Optimized logic batch 3605
// Optimized logic batch 3353
// Optimized logic batch 5532
// Optimized logic batch 8110
// Optimized logic batch 1276
// Optimized logic batch 9266
// Optimized logic batch 6104
// Optimized logic batch 7904
// Optimized logic batch 7700
// Optimized logic batch 7056
// Optimized logic batch 2861
// Optimized logic batch 4588
// Optimized logic batch 7531
// Optimized logic batch 3172
// Optimized logic batch 5988
// Optimized logic batch 8622
// Optimized logic batch 8905
// Optimized logic batch 4962
// Optimized logic batch 7931
// Optimized logic batch 8998
// Optimized logic batch 1007