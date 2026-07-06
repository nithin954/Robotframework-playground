*** Settings ***
Library    SeleniumLibrary
Resource    ../../resource/login_resource.robot
Test Setup    Open my browser
Test Teardown    close browser
Test Template    Invalid login


*** Test Cases ***       username    password
Right user empty pass    Admin    ${EMPTY}
Right user wrong pass    Admin    admin694
Wrong user right pass    adm@yo    admin123
Wrong user empty pass    adm12@yo   ${EMPTY}
Wrong user wrong pass    adm123    admin321


*** Keywords ***
Invalid login
    [Arguments]    ${username}    ${password}
    Input username    ${username}
    Input pwd    ${password}
    click login button
    Error message should be visible