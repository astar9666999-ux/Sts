const { ethers } = require("hardhat");

async function main() {
    // Use your deployed contract address
    const tokenAddress = "0x9333fD0af781a6b355b6e40099c88E7C06CA3789";

    // Retrieve the contract factory
    const MyToken = await ethers.getContractFactory("MyToken");

    // Connect to an existing contract instance
    const myTokenInstance = await MyToken.attach(tokenAddress);

    // Example usage: Call functions or access properties of the contract instance
    console.log("Token name:", await myTokenInstance.name());
    console.log("Token symbol:", await myTokenInstance.symbol());
    console.log("Total supply:", (await myTokenInstance.totalSupply()).toString());
    console.log("Logo URI:", await myTokenInstance.logoURI());
    console.log("Price:", ethers.utils.formatEther(await myTokenInstance.price()).toString());
}

main()
    .then(() => process.exit(0))
    .catch(error => {
        console.error(error);
        process.exit(1);
    });

