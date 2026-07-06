*** Settings ***
Documentation    Working on closing browsers
Library    SeleniumLibrary


*** Variables ***
${BROWSER}    chrome


*** Test Cases ***
TestcaseOnClosingBrowser
    Open Browser    https://demowebshop.tricentis.com/register    ${BROWSER}
    Maximize Browser Window

    Open Browser    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login    ${BROWSER}
    Maximize Browser Window

    # Close Browser
    Close All Browsers
