*** Settings ***
Documentation    Working on User defined keywords.
Library    SeleniumLibrary


*** Keywords ***
LaunchBrowserAndReturn
    [Documentation]    Launch browser.
    [Arguments]    ${appurl}    ${appbrowser}
    Open Browser    ${appurl}    ${appbrowser}
    Maximize Browser Window
    Sleep    10
    ${title}    Get Title
    RETURN    ${title}
