*** Settings ***
Library    RequestsLibrary

*** Variables ***
${IBAN_API}    https://ny652h2ixk.execute-api.eu-west-1.amazonaws.com/Prod/

*** Keywords ***
Request ${AMOUNT} IBAN Numbers For ${COUNTRY}
    Create Session    Iban Api Session    ${IBAN_API}
    ${params}    Create Dictionary    amount=${AMOUNT}    iban=${COUNTRY}
    ${response}    GET On Session     Iban Api Session    url=/iban    params=${params}
    Should Be Equal As Strings    ${response.status_code}    200
        Log    -- REQUEST INFO ---
        Log    GET ${IBAN_API}
        Log    Country: ${COUNTRY}   
        Log    Amount: ${AMOUNT}
        Log    --- RESPONSE INFO --- 
        Log    Status Code: ${response.status_code}   
        Log    Headers: ${response.headers}   
        Log    Body: ${response.text}
    RETURN    ${response}   

Request for All Countries (prepare call)
    Create Session    Iban Prepare call     ${IBAN_API}
    ${params}    Create Dictionary    param=iban
    ${response}    GET On Session    Iban Prepare call    url=/prepare    params=${params}
    RETURN    ${response.json()["iban"]}