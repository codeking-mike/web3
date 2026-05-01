// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SimpleStorage{

    uint256 public myFavoriteNumber; //default value of unint256 is 0 and the default value of a state varibale is internal
    uint256[] listOfFavNumbers;

    struct Person{
            uint256 favoriteNumber;
            string name;
    
    }

    Person public james = Person({favoriteNumber: 2, name: "James"});
    Person[] public myPeople;
    mapping(string => uint256) public nameToFavoriteNumber; //mapping is a key value pair (hash table)

    function store(uint256 _favNumber) public {
        myFavoriteNumber = _favNumber;
    }
    function retrieve() public view returns(uint256){
        return myFavoriteNumber;
    }
    function addPerson(uint256 _favNum, string memory _name) public {
        myPeople.push(Person(_favNum, _name));
        nameToFavoriteNumber[_name] = _favNum;
    
    }

}
