// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

import {FreeLancerProfile, EmployerProfile} from "./types/DeworkTypes.sol";


contract Dwork{

    address public owner;

    FreeLancerProfile [] public freelancerProfile;
    EmployerProfile[] public employerProfile;


    constructor (address _initialOwner){
        owner = _initialOwner;
    }


    function getNumberOfRegisteredFreelancers() public view returns(uint256){
        return freelancerProfile.length;


    }

    function getNumberOFEmployerRegistered() public view returns(uint256){
        return employerProfile.length;
    }


    function registerFreelancerProfile(string calldata name,
    uint8 experienceYears,
    uint256 hourlyRateWei
    ) public {

        uint256 freelancerId = getNumberOfRegisteredFreelancers();
        FreeLancerProfile memory newFreelancer = FreeLancerProfile({
            id:freelancerId,
            name:name,
            wallet:msg.sender,
            experienceYears: experienceYears,
            isAvailableHire:true,
            hourlyRateWei:hourlyRateWei
        });

        freelancerProfile.push(newFreelancer);
    }


    function registeredEmployerProfile (string calldata name) public {
        uint256 employerId = getNumberOFEmployerRegistered();
        EmployerProfile memory newEmployer = EmployerProfile({
            id:employerId,
            name:name,
            isHiring:true,
            wallet:msg.sender

        });

        employerProfile.push(newEmployer);
    }



}