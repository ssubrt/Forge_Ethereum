// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";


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


contract SubratCoin is ERC20 {
    
    constructor(uint initalSupply) ERC20("SubratCoin", "SUB") {

    }
}
