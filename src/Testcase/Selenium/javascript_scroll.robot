*** Settings ***
Documentation    Working on page scrolling.
Library    SeleniumLibrary


*** Variables ***
${URL}     https://www.countries-ofthe-world.com/flags-of-the-world.html
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnScreenshot
    [Documentation]    working on page scrolling.
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Execute Javascript    window.scroll(0,1500)     #(0,1500) it will horizontal and vertical values
    # Scroll Element Into View    css:img[alt='Flag of India']

    Execute Javascript    window.scroll(0,document.body.scrollHeight)     #end of the page
    Sleep    3
    Execute Javascript    window.scroll(0,-document.body.scrollHeight)     #start of the page



    