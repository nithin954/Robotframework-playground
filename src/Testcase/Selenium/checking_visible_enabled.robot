*** Settings ***
Documentation       This suite contains Selenium demo test cases.

Library             SeleniumLibrary


*** Variables ***
${URL}          https://demowebshop.tricentis.com/
${BROWSER}      chrome


*** Test Cases ***
Testing input box
    [Documentation]    Opens browser and verfy input box
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Title Should Be    Demo Web Shop
    Click Link    css:a.ico-register

    Verifytextbox

    Close Browser


*** Keywords ***
Verifytextbox
    [Documentation]    Opens browser and verfy input box
    VAR    ${"f_name"}    name:FirstName

    Element Should Be Visible    ${"f_name"}
    Element Should Be Enabled    ${"f_name"}

    Input Text    ${"f_name"}    Nithin
    Sleep    5

    Clear Element Text    ${"f_name"}
