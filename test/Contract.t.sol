// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/Counter.sol";

// contract TestCounter is Test {
//     Counter c;

//     function setUp() public {
//         c = new Counter(10);
//     }

//     function testInc() public {
//         c.increment();
//         c.increment();
//         assertEq(c.getValue(),12,"ok");
//     }
//     function testDec() public {
//         c.decrement();
//         c.decrement();
//         assertEq(c.getValue(),8,"ok");
//     }

// }


// contract  TestSubratCoin is Test {

//     SubratCoin s;

//     function setup() public {
//         s = new SubratCoin(2);
//     }

//     function testSupply() public {
//         assertEq(uint(2),uint(2), "ok");
//     }


// }


contract TestSubratCoin is Test {

    SubratCoin s;


    function setUp() public {
        s = new SubratCoin();
    }

    function testMint() public{
        s.mint((address(this)),100);
        assertEq(s.balanceOf(address(this)),100,"ok");
        assertEq(s.balanceOf(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f)),0,"ok");

        s.mint((address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f)),100);
        assertEq(s.balanceOf(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f)),100,"ok");
    }

    function testTransfer() public {
        s.mint(address(this),100);
        assertEq(s.balanceOf(address(this)), 100,"ok");
        s.transfer(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 50);
        assertEq(s.balanceOf(address(this)), 50,"ok");
        assertEq(s.balanceOf(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f)), 50,"ok");
    }


    function testApprovals() public {
        s.mint(address(this),100);

        s.approve(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 10);

        assertEq(s.allowance(address(this), address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f)), 10);
        assertEq(s.allowance(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f),address(this)), 0);

        vm.prank(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f));
        s.transferFrom(address(this), address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 5);

        assertEq(s.balanceOf(address(this)),95,"ok");
        assertEq(s.balanceOf(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f)), 5,"ok");
    }

    function testTransferfale() public {
        s.mint(address(this),100);

        s.approve(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 10);

        // s.allowance(address(this),address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f));

        vm.prank(address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f));
        s.transferFrom(address(this),address(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 15);
    }


}
