*** Settings ***
Documentation       This suite contains about Working on timeout.

Library             SeleniumLibrary


*** Variables ***
${URL}          https://demowebshop.tricentis.com/register
${BROWSER}      chrome


*** Test Cases ***
Testcase on timeout
    [Documentation]    working on timeout.
    ${"speed"}=    Get Selenium Speed
    ${"timeout"}=    Get Selenium Timeout
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Log To Console    ${"speed"}
    Log To Console    ${"timeout"}

    Testcaseontimeout

    Close Browser


*** Keywords ***
TestcaseOnSleep
    [Documentation]    working on sleep.
    Sleep    3
    Select Radio Button    Gender    M

    Input Text    name:FirstName    Nithin
    Input Text    name:LastName    Kumar
    Input Text    name:Email    nithin@gmail.com
    Input Password    name:Password    pass123
    Input Password    name:ConfirmPassword    pass123
    Click Button    name=register-button

TestcaseOnSeleniumSpeed
    [Documentation]    working on set selenium speed
    Set Selenium Speed    3
    Select Radio Button    Gender    M

    Input Text    name:FirstName    Nithin
    Input Text    name:LastName    Kumar
    Input Text    name:Email    nithin@gmail.com
    Input Password    name:Password    pass123
    Input Password    name:ConfirmPassword    pass123
    Click Button    name=register-button
    ${"speed"}=    Get Selenium Speed
    Log To Console    ${"speed"}

TestcaseOnTimeout
    [Documentation]    working on timeout.
    Set Selenium Timeout    10
    Wait Until Page Contains    Register    # default timeout 5
    Select Radio Button    Gender    M

    Input Text    name:FirstName    Nithin
    Input Text    name:LastName    Kumar
    Input Text    name:Email    nithin@gmail.com
    Input Password    name:Password    pass123
    Input Password    name:ConfirmPassword    pass123
    Click Button    name=register-button
    ${"timeout"}=    Get Selenium Timeout
    Log    ${"timeout"}

TestcaseOnImplicitWait
    [Documentation]    working on timeout.
    Set Selenium Implicit Wait    10
    Select Radio Button    Gender    M

    Input Text    name:FirstName    Nithin
    Input Text    name:LastName    Kumar
    Input Text    name:Email    nithin@gmail.com
    Input Password    name:Password    pass123
    Input Password    name:ConfirmPassword    pass123
    Click Button    name=register-button

