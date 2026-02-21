// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

import {PriceConverter} from "./PriceConverter.sol";

error notOwner();

contract fundMe {
    using PriceConverter for uint256;

    uint public constant MINIMUM_USD = 5e18;

    address[] public funders;
    mapping(address funder => uint256 amountFunded) public addressToAmountFunded;
    // type casting |
    
    address public immutable i_owner;

    // constructor is a function that called when a code is deploy
    constructor() {
        i_owner = msg.sender;
    }

    function fund() public payable {
        require(msg.value.getConversionRate() >= MINIMUM_USD, "You need to spend more ETH!"); // 1e18 = 1000000000000000000 = 1 * 10 ^ 18 wei = 1 eth
        funders.push(msg.sender);
        // addressToAmountFunded[msg.sender] = addressToAmountFunded[msg.sender] + msg.value;
        addressToAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public onlyOwner {
        // require(msg.sender == owner, "You're not the Owner!!!");

        // Reset the index inside the arrays
        // for (starting index, ending index, step amount)
        for (uint256 funderIndex = 0; funderIndex < funders.length; funderIndex++) {
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
        }

        // reset the arrays
        funders = new address[](0);

        //withdraw the funds

        // 3 different ways to withdraw native currency: transfer, send call

        // msg.sender = address
        // payable(msg.sender) = payable address

        // transfer 
        /*payable(msg.sender).transfer(address(this).balance);*/

        // send
        /*bool sendSuccess = payable(msg.sender).send(address(this).balance);*/
        /*require(sendSuccess, "Send Failed");*/

        // call
        (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call Failed");
    }

    // modifier is allow to create a keyword that can put in function declaration to add some functionality quickly and easily to function
    modifier onlyOwner() {
        // require(msg.sender == i_owner, "You're not the Owner!!!");

        if(msg.sender != i_owner) {
            revert notOwner();
        }
        _;
    }

    // Constant & Immutable is for saving Gas
    // Constant is for value that never change, and Immutable is for value that can change once in constructor but cannot change after that
    // uint256 public constant MINIMUM_USD = 50 * 1e18; // 50 USD
    // uint256 public immutable i_owner;

    // Receive & Fallback is "special function" that tell the contract, if there is a transaction to our contract, without using the spesific function
    receive() external payable{
        fund();
    }

    fallback() external payable {
        fund(); 
    }
}

// Haven't learn
// Enums
// Events 
// Try / catch 
// Function Selectors
// abi.encode / decode
// Hashing 
// Yul / Assumbly


// '''solidity
// code
// '''