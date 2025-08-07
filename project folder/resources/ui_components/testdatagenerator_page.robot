*** Settings ***
Library    Browser
Library    String
Resource    ../config/config.robot

*** Variables ***
${IBAN_DROPDOWN_BUTTON}    id=/iban-header-button
${IBAN_COUNTRY}    id=/iban-0
${IBAN_AMOUNT}    id=/iban-1
${IBAN_GENERATE_BUTTON}    id=/iban-generate-button
${IBAN_RESULT}    id=iban-text    

*** Keywords ***
Expand IBAN
    Click    ${IBAN_DROPDOWN_BUTTON}

Select Country
    [Arguments]    ${country}=Belgium
    Select Options By    ${IBAN_COUNTRY}    value    ${country}

Insert Amount
    [Arguments]    ${amount}=1
    Fill Text    selector=${IBAN_AMOUNT}    txt=${amount}

Generate Iban
    Click    ${IBAN_GENERATE_BUTTON}

Generate IBAN number
    [Arguments]    ${amount}=1   ${country}=Belgium
    Log To Console    Generating ${amount} iban(s) for ${country}
    Expand IBAN
    Select Country    country=${country}
    Insert Amount    amount=${amount}
    Generate Iban
    Wait For Elements State    ${IBAN_RESULT}    visible    timeout=5s
    ${results}=    Get Text    ${IBAN_RESULT}
    ${iban_list}=    Split String    ${results}    \n
    RETURN    ${iban_list}