*** Settings ***
Documentation    Working on count elements.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://testautomationpractice.blogspot.com/
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnScreenshot
    [Documentation]    Working on count elements.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    ${all_link_count}    Get Element Count    xpath://a
    Log To Console    ${all_link_count}

    FOR    ${i}    IN RANGE    1    ${all_link_count}+1
    ${link_text}    Get Text    xpath:(//a)[${i}]
    Log To Console    ${link_text}
        
    END
    

    Close Browser