*** Settings ***
Documentation    Working on Alter windows.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://vinothqaacademy.com/iframe/
${BROWSER}    chrome


*** Test Cases ***
TestcaseOnFrames
    [Documentation]    Working on frames
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Select Frame    name:employeetable     #we can select by id/name/title
    Input Text    id:nameInput    Nithin
    Unselect Frame

    Select Frame    name:popuppage
    Click Button    name:alertbox
    Handle Alert    ACCEPT
    Unselect Frame

    
    Select Frame    name:registeruser
    Input Text    id:vfb-5    Nithin
    Unselect Frame

    Sleep    5
    Close Browser
