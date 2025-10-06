

// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
import "hardhat/console.sol";


contract Auction {


    // DOS -> Denial of Service

    // salvare bids (valori licitate)
    mapping(address => uint256) public bids;

 
    // adresa celui care a licitat cel mai mult
    address public highestBidder; // initial 0
   
    // valoarea licitata cea mai mare salvata
    uint256 public highestBid; // initial 0 //   variabila public -> face automat un getter 


    // payable -> poate primi ETHER (currency nativ)
    function bid() external payable { 
        console.log("Utilizatorul a patit:", msg.value);
        bids[msg.sender] +=  msg.value;

        if (msg.value > highestBid) {
            highestBid = msg.value;
            highestBidder = msg.sender;
        }
    }  

    function withdraw() external  {
        uint256 deposit_value =  bids[msg.sender];
        require(deposit_value > 0, "You do not have any ETHER");

        
        // Reentrancy attack (Etherem Classic vs Ethereum - 2016)
        bids[msg.sender] = 0;
        payable(msg.sender).transfer(deposit_value);
        
        
    }

    function getCurrentContractBalance () public view returns ( uint256 ) {
        return address(this).balance;
    }

}