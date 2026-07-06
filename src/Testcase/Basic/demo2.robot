*** Settings ***
Library    SeleniumLibrary


*** Variables ***
${URL}    https://www.google.com
${BROWSER}    chrome
${SEARCH}    Robot Framework



*** Test Cases ***
Search Google
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Input Text    name:q    ${SEARCH}
    Press Keys    name:q    ENTER

    Wait Until Page Contains    ${SEARCH}

    Close Browser


        
