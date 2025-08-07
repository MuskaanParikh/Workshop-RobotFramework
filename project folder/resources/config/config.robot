*** Settings ***
Library    Browser

*** Variables ***
${TESTDATAGENERATOR_URL}    https://testdatagenerator.bignited.be

*** Keywords ***
Open Testdatagenerator in New Browser Window
    [Arguments]    ${slowMo}=0
    Log To Console    Setting up browser with Slowmo at ${slowMo}
    New Browser    chromium    headless=False    timeout=500    slowMo=${slowMo}
    New Page    ${TESTDATAGENERATOR_URL}
    Wait For Load State    networkidle    timeout=10s