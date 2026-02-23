
const { ethers } = require("hardhat");

async function main() {
    const [deployer] = await ethers.getSigners();

    console.log("Deploying Fantom BTC with the account:", deployer.address);

    const initialSupply = 10; // 10 tokens with 8 decimals
    const logoURI = "https://i.ibb.co/gyNBFJQ/logo.png"; // Replace with your actual logo URI
    const priceFeedAddress = "0xf4766552D15AE4d256Ad41B6cf2933482B0680dc"; // Replace with actual Chainlink BTC/USD price feed address on Fantom

    const MyToken = await ethers.getContractFactory("MyToken");
    const myToken = await MyToken.deploy(logoURI, initialSupply, priceFeedAddress);

    console.log("FantomBTC deployed to:", myToken.address);
    console.log("Logo URI:", await myToken.logoURI());
    console.log("Current BTC Price:", (await myToken.getPrice()).toString());
}

main()
    .then(() => process.exit(0))
    .catch(error => {
        console.error(error);
        process.exit(1);
    });
