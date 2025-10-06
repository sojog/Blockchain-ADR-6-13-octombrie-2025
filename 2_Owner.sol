// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;

import "hardhat/console.sol";

/**
 * @title Owner
 * @dev Set & change owner
 */
contract Owner {

    // ex: 0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2
    address private owner;

    bool private shouldStop; // false


    // event for EVM logging
    // event - NU se salveaza in blockchain
    event OwnerSet(address indexed oldOwner, address indexed newOwner);

    // modifier to check if caller is owner
    // modifier -> decorator in Python
    modifier isOwner() {
        // If the first argument of 'require' evaluates to 'false', execution terminates and all
        // changes to the state and to Ether balances are reverted.
        // This used to consume all gas in old EVM versions, but not anymore.
        // It is often a good idea to use 'require' to check if functions are called correctly.
        // As a second argument, you can also provide an explanation about what went wrong.
        require(msg.sender == owner, "Caller is not owner");
        _;
    }

    modifier isRunning () {
        require(shouldStop == false, "Contract is stopped");
        _;
    }

    /**
     * @dev Set contract deployer as owner
     */
    constructor() {
        // msg - obiect creat de EVM
        // msg.sender - adresa care a trimis tranzactia
        // msg.value - valoarea tranzactiei

        console.log("Owner contract deployed by:", msg.sender);
        owner = msg.sender; // 'msg.sender' is sender of current call, contract deployer for a constructor

        emit OwnerSet(address(0), owner);
    }

    /**
     * @dev Change owner
     * @param newOwner address of new owner
     */
    function changeOwner(address newOwner) public isOwner isRunning {

        // require =  assert pentru rulare
        require(newOwner != address(0), "New owner should not be the zero address");
        
        
        emit OwnerSet(owner, newOwner);
        
        
        owner = newOwner;
    }

    function pauseContract () public isOwner {
        shouldStop = true;
    }

    function startContract () public isOwner {
        shouldStop = false;
    }


    /**
     * @dev Return owner address 
     * @return address of owner
     */
    function getOwner() external view returns (address)  {
        return owner;
    }
} 

// Adresa initiala: 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4 (owner)

// Adresa cu care schimbam: 0x78731D3Ca6b7E34aC0F824c42a7cC18A495cabaB (nou owner)