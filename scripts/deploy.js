const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying DecentralizedIdentity...");

  const Factory = await ethers.getContractFactory("DecentralizedIdentity");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("DecentralizedIdentity deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
