*** Settings ***
Library    Browser

*** Variables ***
${TRAINING_APP_URL}    http://training-frontend-angular.s3-website-eu-west-1.amazonaws.com/

*** Keywords ***
Open TrainingApp in New Browser Window
    [Arguments]    ${slowMo}=0
    Log To Console    Setting up browser with Slowmo at ${slowMo}
    New Browser    chromium    headless=False    timeout=30s    slowMo=${slowMo}
    Set Browser Timeout    timeout=40s
    New Page    ${TRAINING_APP_URL}
    Wait For Load State    networkidle    timeout=10s