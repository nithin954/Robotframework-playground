*** Settings ***
Library    SeleniumLibrary
Variables    ../PageObjects/locators.py

*** Keywords ***
Open login browser
    [Arguments]    ${site_url}    ${browser}
    Open Browser    ${site_url}    ${browser}
    Maximize Browser Window
    Set Browser Implicit Wait    10

Enter Username
    [Arguments]    ${username}
    Input Text    ${input_name}    ${username}

Enter Password
    [Arguments]    ${password}
    Input Password    ${input_pass}    ${password}

Click LogIn
    Click Button    ${login_btn}

Verify Login Succesfull
    Page Should Contain    Dashboard

Close Login Browser
    Sleep    5
    Close All Browsers
