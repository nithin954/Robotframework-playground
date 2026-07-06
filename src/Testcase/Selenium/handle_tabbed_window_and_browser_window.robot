*** Settings ***
Documentation    Working on Alter windows.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://demo.automationtesting.in/Windows.html
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnTabbedWindow
    [Documentation]    working on tabbed windows.

    TestcaseOnMultipleBrowser

    Sleep    5
    Close All Browsers


*** Keywords ***
TestcaseOnTabbedWindow
    [Documentation]
    Open Browser    ${URL}    ${BROWSER}
    Minimize Browser Window
    Click Element    css:a button.btn.btn-info

    Switch Window    Selenium
    Click Element    xpath://span[normalize-space()='Downloads']

TestcaseOnMultipleBrowser
    [Documentation]
    Open Browser    https://www.google.com/    chrome
    Maximize Browser Window

    Open Browser    https://www.bing.com/    chrome
    Maximize Browser Window

    Switch Browser    1
    ${'title'}=    Get Title
    Log To Console    ${'title'}

    Switch Browser    2
    ${'title2'}=    Get Title
    Log To Console    ${'title2'}


