*** Settings ***
Documentation    Working on Html table data.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://testautomationpractice.blogspot.com/
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnScreenshot
    [Documentation]    Working on Html table data.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    ${rows}    Get Element Count    //table[@name='BookTable']/tbody/tr 

    ${columns}    Get Element Count    //table[@name='BookTable']/tbody/tr[1]/th

    Log To Console    ${rows}
    Log To Console    ${columns}

    ${data}    Get Text    xpath://table[@name='BookTable']/tbody/tr[5]/td[1]

    Log To Console    ${data}

    Table Column Should Contain    xpath://table[@name='BookTable']    2    Author

    Table Row Should Contain    xpath://table[@name='BookTable']    4    Learn JS

    Table Cell Should Contain    xpath://table[@name='BookTable']    4    2    Animesh

    Table Header Should Contain    xpath://table[@name='BookTable']    Price

    Close Browser