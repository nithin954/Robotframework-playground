*** Settings ***
Documentation       This suite contains Selenium demo test cases.

Library             SeleniumLibrary


*** Variables ***
# ${url}    https://demo.nopcommerce.com/
${URL}          https://demowebshop.tricentis.com/
${BROWSER}      chrome


*** Test Cases ***
Login Test
    [Documentation]    Opens Google and verifies the title.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Click Link    xpath://a[@class='ico-register']

    Input Text    name=FirstName    Nithin
    Input Text    id=LastName    Kumar

    Click Button    name:register-button

    Sleep    5

    Close Browser
