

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
     
      // Versiunea 1
    // mapping (address => uint256) private _balances;
    // function balanceOf(address _owner) public view returns (uint256 balance) {
    //     return _balances[_owner];
    // }


       // Versiunea 2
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


// // CA - contract account  (ADDRESS)
// 0x3328358128832A260C76A4141e19E2A943CD4B6D
// 0x1c91347f2A44538ce62453BEBd9Aa907C662b4bD
// 0x93f8dddd876c7dBE3323723500e83E202A7C96CC
// 0x5A86858aA3b595FD6663c2296741eF4cd8BC4d01

// // EOA - externally owned accounts (address)
// 0x78731D3Ca6b7E34aC0F824c42a7cC18A495cabaB
// 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4
// 0x14723A09ACff6D2A60DcdF7aA4AFf308FDDC160C