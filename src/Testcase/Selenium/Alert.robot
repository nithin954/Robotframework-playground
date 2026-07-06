*** Settings ***
Documentation    Working on Alter windows.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://testautomationpractice.blogspot.com/
${BROWSER}    chrome


*** Test Cases ***
TestcaseOnAlerts
    [Documentation]    Working on alert windows.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    PromptAlertAccept

    Sleep    5
    Close Browser


*** Keywords ***
SimpleAlertAccept
    [Documentation]    simple alert window.
    Click Button    id:alertBtn

    Handle Alert    ACCEPT

SimpleAlertDismiss
    [Documentation]    simple alert window.
    Click Button    id:alertBtn

    Handle Alert    ACCEPT

ConfirmationAlertAccept
    [Documentation]    Confiramtion alert window.
    Click Button    id:confirmBtn

    Handle Alert    ACCEPT

PromptAlertAccept
    [Documentation]    Prompt alert window.
    Click Button    id:promptBtn

    Input Text Into Alert    text=Nithin    action=ACCEPT





