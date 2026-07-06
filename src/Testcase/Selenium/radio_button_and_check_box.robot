*** Settings ***
Documentation       Working on radio button and check boxes

Library             SeleniumLibrary


*** Variables ***
${URL}          https://testautomationpractice.blogspot.com/
${BROWSER}      chrome


*** Test Cases ***
Test Case Working with radio button and check box
    [Documentation]    Verify radio button selection and checkbox functionality.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    3

    Select Radio Button    gender    female

    Select Checkbox    sunday
    Select Checkbox    monday
    Select Checkbox    friday
    Unselect Checkbox    sunday

    Sleep    5

    Close Browser
