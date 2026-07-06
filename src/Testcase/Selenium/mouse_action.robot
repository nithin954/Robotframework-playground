*** Settings ***
Documentation    Working on Mouse actions rightclick drag and drop.
Library    SeleniumLibrary


*** Variables ***
${BROWSER}    chrome


*** Test Cases ***
TestcasesOnMouseActions
    [Documentation]    Working on Mouse actions

    DragAndDropAction

    Close Browser
    

*** Keywords ***
RightClickAction
    [Documentation]    right click
    Open Browser    https://swisnl.github.io/jQuery-contextMenu/demo.html    ${BROWSER}
    Maximize Browser Window
    
    Open Context Menu    css:span.context-menu-one
    Sleep    3

DoubleClickAction
    [Documentation]    Double click
    Open Browser    https://testautomationpractice.blogspot.com/    ${BROWSER}
    Maximize Browser Window

    Double Click Element    xpath://button[normalize-space()='Copy Text']
    Sleep    3  
    Close Browser


DragAndDropAction
    [Documentation]    Dragging And Drop
    Open Browser    https://testautomationpractice.blogspot.com/    ${BROWSER}
    Maximize Browser Window

    Drag And Drop    id:draggable    id=droppable
    Sleep    3

    