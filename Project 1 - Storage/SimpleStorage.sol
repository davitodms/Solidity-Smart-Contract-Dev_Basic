// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract SimpleStorage {
    // Basic types: boolean, uint, int, address, bytes
    // 1 Bytes = 8 Bits
    // strings == Bytes

    uint256 public MyFavoriteNumber; // 0 by default , Function Visibility Specifiers (Public, Private, External, Internal)

    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    Person[] public listOfPeople;

    mapping (string => uint256) public nameToFavoriteNumber;

    // Person public pat = Person({favoriteNumber: 8, name: "Pat"});

    function store(uint256 _favoriteNumber) public virtual {
        MyFavoriteNumber = _favoriteNumber;
    }

    // view, pure
    function retreive() public view returns(uint256) {
        return MyFavoriteNumber;
    }

    //calldata, memory, storage
    function addPerson(uint256 _favoriteNumber, string memory _name) public {
        listOfPeople.push( Person(_favoriteNumber, _name) );
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}