*** Settings ***
Documentation    Working on Capturing screenshot.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnScreenshot
    [Documentation]    working on capturing screenshot.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    10
    Input Text    name:username    Admin
    Input Password    name:password    admin123
    
    Capture Element Screenshot    css:img[alt='company-branding']    filename=C:\\source\\Robotframework-playground\\logo.png
    Capture Page Screenshot    C:\\source\\Robotframework-playground\\full_page.png

    Close Browser
