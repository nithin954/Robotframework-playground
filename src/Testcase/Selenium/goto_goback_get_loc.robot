*** Settings ***
Documentation    Working on Alter windows.
Library    SeleniumLibrary


*** Test Cases ***
TestcaseOnNavigation
    [Documentation]    Testcase on navigation
    Open Browser    https://www.google.com/    chrome
    Maximize Browser Window
    Sleep    3
    PrintCurrenLocation

    Go To    https://www.bing.com/
    PrintCurrenLocation
    Sleep    3

    Go Back
    PrintCurrenLocation
    Sleep    3

    Close Browser

*** Keywords ***
PrintCurrenLocation
    [Documentation]    get location
    ${loc}    Get Location
    Log To Console    ${loc}

