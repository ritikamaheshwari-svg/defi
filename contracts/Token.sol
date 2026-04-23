// SPDX-License-Identifier: UNLICENSED
pragma solidity >=0.5.0 <0.9.0;

contract Token{
    string public name="HARDHAT TOKEN";
    string public symbol = "HHT";
    uint public totalSupply = 10000;
    address public owner;

    mapping(address=>uint256) balances;

    constructor(){
        balances[msg.sender] = totalSupply;
        owner=msg.sender;
    }

    function balanceOf( address account) external view returns(uint){
        return balances[account];
    }

    function transfer(address to, uint amount) external {
        require(balances[msg.sender] >= amount, "Not Enough tokens");
        balances[msg.sender] -= amount;
        balances[to]+=amount;
    }
}
