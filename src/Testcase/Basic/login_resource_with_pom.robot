*** Settings ***
Library    SeleniumLibrary
Resource    ../../Resource/login_pom_resource.robot


*** Variables ***
${URL}    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    chrome


*** Test Cases ***
TC1 Login verification using POM
    Open login browser    ${URL}    ${BROWSER}
    Enter Username    Admin
    Enter Password    admin123
    Click LogIn
    Verify Login Succesfull
    Close Login Browser



