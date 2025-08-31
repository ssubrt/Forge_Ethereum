// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { console } from "forge-std/console.sol";


// contract Counter {
//     uint private num;


//     constructor (uint _num) {
//         num = _num;
//     }


//     function increment() public{
//         num++;
//     }

//     function decrement() public {
//         num--;
//     }

//     function getValue() public view returns (uint) {
//         return num;
//     }

// }


// contract SubratCoin is ERC20 {

//     address public owner;
    
//     constructor(uint _initalSupply) ERC20("SubratCoin", "SUB") {
//         _mint(msg.sender, _initalSupply);
//         owner = msg.sender;
//     }

//     function mint(address to, uint amount) public {
//         require(msg.sender == owner, "Only owner can mint");
//         _mint(to, amount);
//     }
// }



contract SubratCoin is ERC20{
    constructor() ERC20("SubratCoin","Sub"){
    }

    function mint(address to,uint amount) public {
        console.log("Minting %d tokens to %s", amount, to);
        _mint(to,amount);
    }

    function showBalance(address account) public view returns(uint) {
        return balanceOf(account);
    }

}