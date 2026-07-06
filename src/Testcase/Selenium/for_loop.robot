*** Test Cases ***
Forloop1
    FOR    ${i}    IN RANGE    1    10
    Log To Console    ${i}
        
    END

Forloop2
    FOR    ${i}    IN    1 2 3 4 5 6 7 8
        Log To Console    ${i}
        
    END

Forloop3
    FOR    ${i}    IN    1  2  3  4  5  6  7  8
        Log To Console    ${i}
        
    END

ForloopWithList
    @{items}    Create List    1    2    3    4    5    6    7
    FOR    ${i}    IN    @{items}
    Log To Console    ${i}
        
    END

FOrloop4
    FOR    ${i}    IN    john    david    smith    scott
    Log To Console    ${i}
    END

Forloop5
    @{namelist}    Create List    john    david    smith    scott
    FOR    ${i}    IN    @{namelist}
    Log To Console    ${i}
        
    END
    
Forloop6WithExit
    @{items}    Create List    1    2    3    4    5    6    7

    FOR    ${i}    IN    @{items}
        Log To Console    ${i}
        IF    ${i} == 3
            BREAK   
        END
        
    END
    

    
    
    