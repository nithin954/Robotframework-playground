
# Robot Framework with SeleniumLibrary - Complete Beginner Notes

> These notes are organized for learning, interview preparation, and GitHub reference.

---

# Table of Contents

1. Introduction
2. Features
3. Prerequisites
4. Installation
5. Recommended VS Code Extension
6. Project Structure
7. Robot File Structure
8. Variables
9. Test Cases
10. Selenium Keywords
11. Runtime Variables (VAR)
12. Waits
13. Radio Buttons, Checkboxes & Dropdowns
14. Logging
15. Browser Commands
16. Loops
17. Setup & Teardown
18. Tags
19. Page Object Model (POM)
20. Command Line Execution
21. Parallel Execution (Pabot)
22. Improvements & Missing Topics
23. Best Practices

---

# 1. Introduction

Robot Framework is a generic test automation framework mainly used for Acceptance Testing (ATDD).

- Acceptance Test Driven Development (ATDD)
- Keyword Driven Testing
- Supports Python and Java libraries
- Easy to read syntax
- Extensible using custom keywords

---

# 2. Features

- Keyword Driven Testing
- Cross Platform
- HTML Reports
- Selenium Support
- Parallel Execution (Pabot)
- CI/CD Friendly

---

# 3. Prerequisites

- Python 3.x
- VS Code / PyCharm
- Chrome Browser

---

# 4. Installation

## Create Virtual Environment

```bash
python -m venv .venv
```

Activate

```bash
.venv\Scripts\activate
```

Install packages

```bash
uv add robotframework
uv add robotframework-seleniumlibrary
uv add selenium
uv add webdriver-manager
uv add robotframework-pabot
```

---

# 5. VS Code Extension

Install:

- RobotCode - Robot Framework Support (d-biehl.robotcode)

File extension:

```text
filename.robot
```

---

# 6. Project Structure

```text
RobotFrameworkProject/
│
├── tests/
│   ├── login.robot
│   ├── search.robot
│   └── signup.robot
│
├── resources/
│   ├── keywords.robot
│   └── variables.robot
│
├── pageObjects/
│   └── locators.py
│
├── reports/
├── screenshots/
├── logs/
├── requirements.txt
└── README.md
```

---

# 7. Robot File Structure

```robot
*** Settings ***
*** Variables ***
*** Test Cases ***
*** Keywords ***
```

Settings

```robot
*** Settings ***
Library    SeleniumLibrary
```

Variables

```robot
*** Variables ***
${URL}    https://www.google.com
${BROWSER}    chrome
```

---

# 8. Variables

Prefer variables instead of hardcoding.

```robot
${URL}
@{LIST}
&{DICT}
```

Runtime variable (Robot Framework 7)

```robot
VAR    ${first_name_locator}    name=FirstName
Element Should Be Visible    ${first_name_locator}
```

---

# 9. Test Case Example

```robot
*** Test Cases ***
Open Google
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Title Should Be    Google
    Close Browser
```

Google Search

```robot
Input Text    name=q    Robot Framework
Press Keys    name=q    ENTER
Wait Until Page Contains    Robot Framework
```

---

# 10. Common Selenium Keywords

```robot
Input Text
Input Password
Click Button
Click Element
Title Should Be
Page Should Contain
Element Should Be Visible
Capture Page Screenshot
Capture Element Screenshot
```

---

# 11. Waits

Execution Delay

```robot
Set Selenium Speed    5s
```

Timeout

```robot
Set Selenium Timeout    10s
```

Implicit Wait

```robot
Set Selenium Implicit Wait    5s
```

Prefer waits instead of Sleep.

---

# 12. Radio Buttons, Checkboxes & Dropdowns

```robot
Select Radio Button    gender    female
```

```robot
Select Checkbox    sunday
```

Dropdown

```robot
Select From List By Value    country    germany
Select From List By Index    country    6
Select From List By Label    country    India
```

Multiple selection

```robot
Select From List By Value    colors    red
Select From List By Value    colors    blue
Unselect From List By Value    colors    red
```

---

# 13. Logging

```robot
Log
```

Logs to HTML report.

```robot
Log To Console
```

Logs to terminal.

---

# 14. Browser Commands

```robot
Open Browser
Close Browser
Close All Browsers
Go To
Go Back
Reload Page
Get Location
```

---

# 15. Loops

```robot
FOR    ${i}    IN RANGE    1    10
    Log To Console    ${i}
END
```

Modern Robot Framework

```robot
IF    ${i} == 5
    BREAK
END
```

---

# 16. Setup & Teardown

```robot
*** Settings ***
Suite Setup       Log To Console    Opening browser
Suite Teardown    Log To Console    Closing browser
Test Setup        Log To Console    Login
Test Teardown     Log To Console    Logout
```

---

# 17. Tags

```robot
[Tags]    smoke
```

```robot
[Tags]    regression
```

Run

```bash
robot -i regression testcase/basic/grouping_test.robot
robot -e regression testcase/basic/grouping_test.robot
robot -i regression -e smoke testcase/basic/grouping_test.robot
```

---

# 18. Page Object Model (POM)

Purpose:

Avoid duplicate locators. Update locators in one place.

locators.py

```python
input_name = "name=username"
input_pass = "name=password"
login_btn = "xpath=//button[@type='submit']"
```

Import

```robot
Variables    ../PageObjects/locators.py
```

Usage

```robot
Input Text    ${input_name}    Admin
Input Password    ${input_pass}    admin123
Click Button    ${login_btn}
```

---

# 19. Command Line Execution

Run Suite

```bash
robot tests/login.robot
```

Specific Test

```bash
robot -t "Login Test" tests/login.robot
```

By Suite Name

```bash
robot -s Login tests/
```

Reports

```bash
robot --outputdir Results tests/
```

Pass Browser

```bash
robot --outputdir Results --variable BROWSER:chrome tests/
```

Custom Report

```bash
robot --outputdir Results --log log.html --report report.html --output output.xml tests/
```

Dry Run

```bash
robot --dryrun tests/
```

Listener

```bash
robot --listener listener.py tests/
```

---

# 20. Parallel Execution (Pabot)

```bash
pabot tests/
```

```bash
pabot --processes 2 tests/
```

```bash
pabot --processes 3 --outputdir Results Testcase/Basic/login*.robot
```

```bash
pabot --processes 4 --testlevelsplit tests/
```

---


# 22. Best Practices

- Use Page Object Model
- Use Resource Files
- Use Variables
- Keep Keywords Reusable
- Prefer Explicit Waits
- Avoid Sleep
- One Assertion Per Test
- Close Browser in Teardown
- Tag Test Cases
- Avoid Duplicate Locators
- Use `name=username` instead of `name:username`
- Use `VAR    ${variable}` (without quotes)


---

# 23. Resource Files

Resource files help reuse keywords and variables across multiple test suites.

```robot
*** Settings ***
Resource    ../resources/common.robot
```

**Example**

```robot
# common.robot
*** Keywords ***
Open Login Page
    Open Browser    https://google.com    chrome
```

---

# 24. Python Variable Files

Store variables in a Python file.

```python
URL = "https://google.com"
BROWSER = "chrome"
```

Import:

```robot
*** Settings ***
Variables    variables.py
```

Use:

```robot
Open Browser    ${URL}    ${BROWSER}
```

---

# 25. IF / ELSE

```robot
IF    ${status} == "PASS"
    Log    Test Passed
ELSE
    Log    Test Failed
END
```

---

# 26. WHILE

```robot
VAR    ${count}    1

WHILE    ${count} < 5
    Log To Console    ${count}
    ${count}=    Evaluate    ${count}+1
END
```

---

# 27. TRY / EXCEPT

```robot
TRY
    Click Button    id=submit
EXCEPT
    Log    Submit button not found
END
```

---

# 28. BREAK / CONTINUE

```robot
FOR    ${i}    IN RANGE    1    10
    IF    ${i} == 5
        BREAK
    END
    Log    ${i}
END
```

```robot
FOR    ${i}    IN RANGE    1    5
    IF    ${i} == 3
        CONTINUE
    END
    Log    ${i}
END
```

---

# 29. Assertions

```robot
Title Should Be    Google
Page Should Contain    Gmail
Element Should Be Visible    name=q
Location Should Contain    google
Checkbox Should Be Selected    id=remember
```

---

# 30. Screenshots

```robot
Capture Page Screenshot
Capture Element Screenshot    name=q
```

---

# 31. Alerts

```robot
Alert Should Be Present
Handle Alert
```

---

# 32. Frames

```robot
Select Frame    index=0
Input Text    name=username    Admin
Unselect Frame
```

---

# 33. Windows

```robot
${handles}    Get Window Handles
Switch Window    NEW
Close Window
```

---

# 34. Navigation

```robot
Go To    https://bing.com
Go Back
Reload Page
Get Location
```

---

# 35. Mouse Actions

```robot
Double Click Element    id=button
Open Context Menu    id=image
Drag And Drop    id=source    id=target
```

---

# 36. Keyboard Actions

```robot
Press Keys    name=q    ENTER
Key Down    CTRL
Key Up    CTRL
```

---

# 37. Tables

```robot
Table Cell Should Contain    id=customers    2    3    John
Table Column Should Contain    id=customers    2    Germany
```

---

# 38. File Upload

```robot
Choose File    id=fileUpload    C:/Users/Nithin/Documents/file.txt
```

---

# 39. Execute JavaScript

```robot
Execute JavaScript    window.scrollTo(0,document.body.scrollHeight)
```

---

# 40. Debugging

Useful keywords:

```robot
Log Variables
Log Source
Pause Execution
```

---

# 41. Listener

Custom listeners execute code during test execution.

Run:

```bash
robot --listener listener.py tests/
```

---

# 42. Enterprise Framework Structure

```text
RobotFrameworkProject/
│
├── tests/
├── resources/
├── pageObjects/
├── libraries/
├── variables/
├── reports/
├── screenshots/
├── logs/
├── data/
├── requirements.txt
└── README.md
```

Purpose:

- **tests/** → Test suites
- **resources/** → Reusable keywords
- **pageObjects/** → Locators
- **libraries/** → Custom Python libraries
- **variables/** → Python variable files
- **reports/** → output.xml, log.html, report.html
- **screenshots/** → Failure screenshots
- **logs/** → Execution logs
- **data/** → Test data (CSV, JSON, Excel)

