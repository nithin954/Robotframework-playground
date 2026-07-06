*** Settings ***
Documentation    Working on User defined keywords.
Library    SeleniumLibrary
Resource   ../../resource/seleniumresource.robot


*** Variables ***
${URL}     https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnScreenshot
    [Documentation]    Working on User defined keywords.
    ${page_title}    LaunchBrowserAndReturn    ${URL}    ${BROWSER}
    Log To Console    ${page_title}
    Log    ${page_title}
    Input Text    name:username    Admin
    Input Password    name:password    admin123


*** Keywords ***
LaunchBrowser
    [Documentation]    Launch browser.
    [Arguments]    ${appurl}    ${appbrowser}
    Open Browser    ${appurl}    ${appbrowser}
    Maximize Browser Window
    Sleep    10
