// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

import {FreeLancerProfile} from "./types/DeworkTypes.sol";


contract Dwork{

    address public owner;

    FreeLancerProfile [] public freelancerProfile;


    constructor (address _initialOwner){
        owner = _initialOwner;
    }


    function getNumberOfRegisteredFreelancers() public view returns(uint256){
        return freelancerProfile.length;


    }


    function registerFreelancerProfile(string calldata name,
    uint8 experienceYears,
    uint256 hourlyRateWei
    ) public {

        uint256 freelancerId = getNumberOfRegisteredFreelancers();
        FreelancerProfile memory freelancerProfile = FreelancerProfile({
            id:freelancerId,
            name:name,
            wallet:msg.sender,
            experienceYears: experienceYears,
            isAvailableHire:true,
            hourlyRateWei:hourlyRateWei
        })
    }



}