// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

interface AggregatorV3Interface {
    function latestRoundData() external view returns (
        uint80 roundID,
        int256 answer,
        uint256 startedAt,
        uint256 updatedAt,
        uint80 answeredInRound
    );
}

contract FantomWBTC is ERC20 {
    AggregatorV3Interface internal priceFeed;
    address public owner;

    constructor(address _priceFeed) ERC20("Wrapped Bitcoin Fantom", "WBTC-F") {
        priceFeed = AggregatorV3Interface(_priceFeed);
        owner = msg.sender; // Set contract deployer as the owner
        _mint(msg.sender, 1000000 * 10**18); // Mint initial supply to the deployer
    }

    function getLatestPrice() public view returns (uint256) {
        (
            uint80 roundID, 
            int256 price,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        ) = priceFeed.latestRoundData();
        return uint256(price);
    }

    function mint(address to, uint256 amount) public {
        require(msg.sender == owner, "Only the owner can mint tokens");
        _mint(to, amount);
    }
}

