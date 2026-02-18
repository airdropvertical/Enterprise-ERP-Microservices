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

// Optimized logic batch 6364
// Optimized logic batch 8506
// Optimized logic batch 5167
// Optimized logic batch 7775
// Optimized logic batch 9305
// Optimized logic batch 2434
// Optimized logic batch 4491
// Optimized logic batch 2228
// Optimized logic batch 9010
// Optimized logic batch 6097
// Optimized logic batch 1687
// Optimized logic batch 5355
// Optimized logic batch 9119
// Optimized logic batch 1311
// Optimized logic batch 8471
// Optimized logic batch 3677
// Optimized logic batch 5397
// Optimized logic batch 5271
// Optimized logic batch 4216
// Optimized logic batch 5619
// Optimized logic batch 5461
// Optimized logic batch 8005
// Optimized logic batch 5493
// Optimized logic batch 4021