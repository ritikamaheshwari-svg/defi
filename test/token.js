const {expect} = require("chai");
const { ethers } = require("ethers");
const { isCallTrace } = require("hardhat/internal/hardhat-network/stack-traces/message-trace");

describe("Token contract", function (){
     it("Deployment should assign the total supplt of tokens tp the owner", async function(){

        const[owner] = await ethers.getSigners();
        console.log("Signers object: ",owner);
        const Token = await ethers.getContractFactory("Token");
        const hardhatToken = await Token.deploy();
        const ownerBalance = await hardhatToken.balanceOf(owner.address);
     })
})