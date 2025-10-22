// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PerumahanStruct{

    struct Rumah{
        string nopr;
        string namepr;
        string alamatpr;
        uint256 pricepr;
    }
    
    //untuk menyimpan datarumah
    Rumah[] public rumahs;
    //idunik menggunakan nopr
    string[] public listnopr;
    //rumah searching by Nopr
    mapping(string => Rumah) public rumahByNopr;
    address public owner;

    function addRumah(string memory _nopr, string memory _namepr, string memory _alamantpr, uint256 _price) public {
      Rumah memory rumahBaru = Rumah(_nopr, _namepr, _alamantpr, _price);   
      rumahs.push(rumahBaru);
      listnopr.push(_nopr);
      rumahByNopr[_nopr] = rumahBaru;
    }

}