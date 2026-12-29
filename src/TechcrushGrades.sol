// license 
// version 
// contract
// import
// data types
    // mapping 
    // unint etc
// modifier
// errors
// require
// events
// recieive and fallback functions
// funtion

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import {TechcrushActors} from "./TechcrushActor.sol";
contract TechcrushGrades is TechcrushActors {

    error StudentCreatedAlready();
    // tutor can create a student 
    struct Student {
        string name;
        address student;
        uint256 score;
        bool hasPassed;
        bool studentCreated;
    }

    mapping (address => Student) public studentFiles;
                // address    | Student files
                // address 2  | studetn files2 
    

    function createStudent(
        string memory _name,
        address studentAccount
    ) public {
        // check
        // if a student have been created before, do not allow the student recreate a file
        if (studentFiles[studentAccount].studentCreated == true) {
            revert StudentCreatedAlready();
        }
        // if the student does have up to 2 eth revert
        
        // effect 

        //we will add the data to the struct mapping student files 
        
        // interactions
        // take the stuent 2 eth
    }
    function recordStudentScores(address _student, uint256 _score)public 
    { studentFiles[_student].score = _score; if (_score > 65) 
    { studentFiles[_student].hasPassed = true; } else 
    { studentFiles[_student].hasPassed = false; 
    }   
    function recordStudentScores(address _student, uint256 _score) public {
    if (!studentFiles[_student].studentCreated) {
        revert StudentNotFound(); // adjust to match your custom error name
    }

    studentFiles[_student].score = _score;
    studentFiles[_student].hasPassed = _score > 65;
}
}
