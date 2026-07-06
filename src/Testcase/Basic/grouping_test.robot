*** Settings ***
Suite Setup    Log To Console    Opening browser
Suite Teardown    Log To Console    closing browser
Test Setup    Log To Console    login to application
Test Teardown    Log To Console    logout from application

*** Test Cases ***
TC1 Prepaid Recharge
    [Tags]    smoke
    Log To Console    This is prepaid recharge

TC2 Postpaid Recharge
    [Tags]    smoke
    Log To Console    This is postpaid recharge

TC3 Search
    [Tags]    regression
    Log To Console    This is search testcase

TC4 Advanced Search
    [Tags]    regression
    Log To Console    This is Adv search