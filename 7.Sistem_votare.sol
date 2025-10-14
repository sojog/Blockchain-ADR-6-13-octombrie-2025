

// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
import "hardhat/console.sol";  

contract SistemVotare {
    
    string motiune;

    mapping (address => bool) public cei_care_au_drept_de_vot;
    mapping (address => bool) public cei_care_au_votat;

    address public owner;

    uint256 public voturi_pro;
    uint256 public  voturi_contra;

    constructor (address[] memory adrese_votanti) {
        motiune = "In ce directie merge proiectul";
        console.log("Motiunea este: %s", motiune);

        owner = msg.sender;

        for  (uint i = 0; i < adrese_votanti.length; i++) { 
            cei_care_au_drept_de_vot[adrese_votanti[i]] = true;
            console.log("Adresa %s este inregistrata", adrese_votanti[i]);
        }  

    }

    function adauga_votant( address votant_nou ) public {
        require(msg.sender == owner, "Nu ai drept de adaugare a unui votant nou");
        cei_care_au_drept_de_vot[votant_nou] = true;
    }

    function voteaza(bool este_pro) public {
        // Daca este TRUE trece mai departe, daca nu eroare
        require(cei_care_au_drept_de_vot[msg.sender] == true, "Nu ai drept de vot");
        // Daca este FALSE trece mai departe, daca nu eroare
        require(cei_care_au_votat[msg.sender] == false, "Deja ai votat");
        if (este_pro == true) {
            voturi_pro ++ ;
        }
        else {
            voturi_contra ++;
        }
        cei_care_au_votat[msg.sender] = true;
    }

}

// [0x5B38Da6a701c568545dCfcB03FcB875f56beddC4, 0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2, 0x4B20993Bc481177ec7E8f571ceCaE8A9e22C02db]

