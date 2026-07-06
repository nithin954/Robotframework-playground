*** Settings ***
Documentation    login
Library    SeleniumLibrary

#Admin
#admin123


*** Variables ***
${URL}    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    chrome

*** Keywords ***
Open my browser
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    10

close browser
    Close All Browsers

Input username
    [Arguments]    ${username}
    Input Text    name:username    ${username}

Input pwd
    [Arguments]    ${password}
    Input Password    name:password    ${password}

click login button
    Click Button    css:button[type='submit']

click log out button
    Click Element    css:.oxd-userdropdown-name
    Click Link    xpath://a[normalize-space()='Logout']

Dash board page should be visible
    Page Should Contain    Dashboard

Error message should be visible
    Page Should Contain    Invalid credentials
    
    