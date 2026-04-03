// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Import OpenZeppelin contracts
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract Az16Canopy is ERC20, Ownable {

    uint256 public constant MAX_SUPPLY = 415360000 * 10 ** 18;

    constructor() ERC20("Az16 Canopy", "AZCN") {
        // Mint Genesis Supply: 100,000,000 AZCN
        _mint(msg.sender, 100000000 * 10 ** decimals());
    }

    // Mint function (controlled)
    function mint(address to, uint256 amount) external onlyOwner {
        require(totalSupply() + amount <= MAX_SUPPLY, "Max supply exceeded");
        _mint(to, amount);
    }

    // Optional burn function
    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }
}