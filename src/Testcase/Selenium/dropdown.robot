*** Settings ***
Documentation       This suite contains about drop down.

Library             SeleniumLibrary


*** Variables ***
${URL}          https://testautomationpractice.blogspot.com/
${BROWSER}      chrome


*** Test Cases ***
Test case on drop down and lists
    [Documentation]    Working with dropdown functionality.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Select From List By Value    country    germany
    Sleep    3
    Select From List By Index    country    6
    Sleep    3
    Select From List By Label    country    India

    Selectmultipleitems

    Sleep    5

    Close Browser


*** Keywords ***
Selectmultipleitems
    [Documentation]    Working with list dropdown functionality.
    Select From List By Value    colors    red
    Select From List By Value    colors    blue
    Select From List By Value    colors    yellow
    Select From List By Value    colors    green
    Sleep    5
    Unselect From List By Value    colors    red
    Unselect From List By Value    colors    green
