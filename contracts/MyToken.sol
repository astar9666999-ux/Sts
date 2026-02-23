// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "./AggregatorV3Interface.sol";
contract MyToken is ERC20 {
    string private _logoURI;
    AggregatorV3Interface internal priceFeed;
    uint8 private constant DECIMALS = 8; // Set decimals to 8

    constructor(
        string memory logoURI_,
        uint256 initialSupply_,
        address priceFeedAddress
    ) ERC20("Bitcoin", "BTC") {
        _mint(msg.sender, initialSupply_ * (10 ** DECIMALS)); // Adjust minting with decimals
        _logoURI = logoURI_;
        priceFeed = AggregatorV3Interface(priceFeedAddress);
    }

    function logoURI() public view returns (string memory) {
        return _logoURI;
    }

    function getPrice() public view returns (uint256) {
        (
            uint80 roundID, 
            int price,
            uint startedAt,
            uint timeStamp,
            uint80 answeredInRound
        ) = priceFeed.latestRoundData();
        return uint256(price);
    }

    function decimals() public view virtual override returns (uint8) {
        return DECIMALS;
    }

    function mint(address account, uint256 amount) public {
        _mint(account, amount * (10 ** DECIMALS)); // Adjust minting with decimals
    }
}

