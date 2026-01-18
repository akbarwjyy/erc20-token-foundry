pragma solidity ^0.8.30;

import {Test, console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";

contract TokenTest is Test {
    Token public token;
    address alice = makeAddr("alice");
    address bob = makeAddr("bob");

    function setUp() public {
        token = new Token();
        
        console.log("alice", address(alice));
        console.log("bob", address(bob));
    }
    
    function testName() public {
        assertEq(token.name(), "BAHLIL MENTRI");
    }

    function testSymbol() public {
        assertEq(token.symbol(), "BAHLIL");
    }

    function testMint() public {
        token.mint(alice, 1e19);
        assertEq(token.balanceOf(alice), 1e19);
    }

    function testBurn() public {
        token.mint(alice, 1e19);
        token.burn(alice, 1e19);
        assertEq(token.balanceOf(alice), 0);
    }

    function testTransfer() public {
        token.mint(alice, 1000e19);

        console.log("Before");
        console.log("Alice Belance = ", token.balanceOf(alice));    
        console.log("Bob Belance = ", token.balanceOf(bob));

        vm.startPrank(alice);
        token.transfer(bob, 500e19);
        vm.stopPrank();

        console.log("After");
        console.log("Alice Belance = ", token.balanceOf(alice));
        console.log("Bob Belance = ", token.balanceOf(bob));
    }

    function testMintError() public {
        vm.expectRevert(Token.ERC20ExceedsMintAmount.selector);
        token.mint(alice, 1_001e19);
    } 
    // function test_Mint() public {
    //     token.mint(address(this), 1000);
    //     assertEq(token.balanceOf(address(this)), 1000);
    // }

    // function test_Burn() public {
    //     token.mint(address(this), 1000);
    //     token.burn(address(this), 400);
    //     assertEq(token.balanceOf(address(this)), 600);
    // }

    // function test_Decimals() public {
    //     uint8 dec = token.decimals();
    //     assertEq(dec, 19);
    // }
}