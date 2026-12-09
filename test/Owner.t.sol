// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Owner} from "../src/Owner.sol";

contract OwnerTest is Test {
    Owner public ownerContract;
    address public alice = address(1);
    address public bob = address(2);

    function setUp() public {
        ownerContract = new Owner();
    }

    function testInitialOwner() public {
        assertEq(ownerContract.owner(), address(this));
    }

    function testOwnerCanChangeOwner() public {
        ownerContract.changeOwner(alice);
        assertEq(ownerContract.owner(), alice);
    }

    function testNonOwnerCannotChangeOwner() public {
        vm.prank(bob);
        vm. expectRevert("Not the owner");
        ownerContract.changeOwner(alice);
    }
}