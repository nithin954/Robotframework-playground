*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}       https://www.google.com
${BROWSER}   chrome

*** Test Cases ***
Open Google
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Title Should Be    Google
    Close Browser