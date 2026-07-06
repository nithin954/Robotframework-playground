*** Settings ***
Documentation       This suite contains Selenium demo test cases.

Library             SeleniumLibrary


*** Variables ***
${URL}          https://demowebshop.tricentis.com/
${BROWSER}      chrome


*** Test Cases ***
Log in test2
    [Documentation]    Opens Browser and login.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Click Link    css:a.ico-register

    Enter Data

    Click Button    name=register-button

    Sleep    5

    Close Browser


*** Keywords ***
Enter Data
    [Documentation]    Enters username and password into the login form.
    Input Text    id=FirstName    nithin
    Input Text    id=LastName    Kumar
    Input Text    name=Email    nithin@co.in
    Input Password    name=Password    pasword123
    Input Password    id=ConfirmPassword    pasword123
