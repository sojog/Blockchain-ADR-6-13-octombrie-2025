

// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
import "hardhat/console.sol";  



contract ADRCoin {

    event Transfer(address indexed _from, address indexed _to, uint256 _value);
    event Approval(address indexed _owner, address indexed _spender, uint256 _value);

    // implementeaza un standard ERC20
    
    string public name = "ADRCoin";
    string public symbol = "ADR";

    // 2 * 8 - 1
    uint8 public decimals = 18;

    uint256 public totalSupply = 1000000000000000000000000;
     
    mapping (address => uint256) public balanceOf;

    address private owner;

    constructor () {
        owner = msg.sender;
        balanceOf[msg.sender] = totalSupply;
    }

    // msg.sender -> cheama functia
    // adresa _to -> va primi valoarea transformata (_value)
    function transfer(address _to, uint256 _value) public returns (bool success) {
        
        // require(_to != 0x0, "Invalid address");
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        
        // TRANSFER EFECTIV
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;

        return true;
    }
  
 
    // TRANSFER in numele alteri persoane 
    mapping ( address => mapping (address => uint256) ) public allowance;

    function approve(address _spender, uint256 _value) public returns (bool success) {
        allowance[msg.sender] [_spender] = _value;

        emit Approval(msg.sender,  _spender, _value);

        return true;
    }
    // Transfer in numele unei adrese
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {

        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");

        // Nu mai pot sa folosit ca permisiune valorile transferate ....!!!
        allowance[_from][msg.sender] -= _value;

          // TRANSFER EFECTIV
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;

        emit Transfer(_from,  _to, _value);

        return true;

    }


}

// Un fel de DAO
contract SistemVotare {
    
    string motiune;

    // mapping (address => bool) public cei_care_au_drept_de_vot;
    mapping (address => bool) public cei_care_au_votat;

    address public owner;

    uint256 public voturi_pro;
    uint256 public  voturi_contra;

    ADRCoin public coin_contract;

    // 0x0498B7c793D7432Cd9dB27fb02fc9cfdBAfA1Fd3
    constructor (address _contract_address) {
        motiune = "In ce directie merge proiectul";
        console.log("Motiunea este: %s", motiune);

        owner = msg.sender;

        coin_contract = ADRCoin(_contract_address);

    }


    function voteaza(bool este_pro) public {
        // Daca este TRUE trece mai departe, daca nu eroare
        // require(cei_care_au_drept_de_vot[msg.sender] == true, "Nu ai drept de vot");

        require(coin_contract.balanceOf(msg.sender) > 0);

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

