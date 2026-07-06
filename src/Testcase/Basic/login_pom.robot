*** Settings ***
Library    SeleniumLibrary
Variables    ../../PageObjects/locators.py


*** Variables ***
${URL}    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    chrome


*** Test Cases ***
TC1 on Page Object Model
    [Documentation]
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    5

    Input Text    ${input_name}    Admin
    Input Password    ${input_pass}    admin123

    Click Button    ${login_btn}

    Close Browser

