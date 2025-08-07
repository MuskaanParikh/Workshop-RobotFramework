*** Settings ***
Resource    ../../resources/api/iban_api.robot
Resource    ../../resources/config/iban_countries.data.robot
Resource    ../../resources/utils/verificator.robot
Library    Collections
Default Tags     API

*** Test Cases ***
Test Iban For Belgium
    [Tags]    Iban    Regression
    ${response}    Request 1 IBAN Numbers For Belgium
    IBAN Regex Verification    ${response.json()["iban"][0]}

Test Iban For All Countries
    ${countries}    Request for All Countries (prepare call)
    FOR    ${country}    IN    @{countries}
        ${response}    Request 1 IBAN Numbers For ${country}
        IBAN Regex Verification    ${response.json()["iban"][0]}
    END

Test 10 IBAN Numbers For Each Available Country
    [Tags]    Iban
    ${IBANOBJECTS}=       Create List
    FOR    ${COUNTRY}    IN    @{IBANCOUNTRIES}
        ${response}=      Request 10 IBAN Numbers For ${COUNTRY}
        ${body}=          Convert To Dictionary    ${response.json()}
        ${iban_list}=     Get From Dictionary      ${body}    iban
        ${IBAN_OBJECT}=   Create Dictionary    country=${COUNTRY}    ibans=${iban_list}
        Append To List    ${IBANOBJECTS}       ${IBAN_OBJECT}
    END
    FOR    ${IBAN_OBJECT}    IN    @{IBANOBJECTS}
        ${COUNTRY}=         Get From Dictionary    ${IBAN_OBJECT}    country
        ${IBANS}=           Get From Dictionary    ${IBAN_OBJECT}    ibans
        FOR    ${IBAN}    IN    @{IBANS}
            Log    Verifying IBAN: ${IBAN} from ${COUNTRY}
            IBAN Regex Verification    ${IBAN}
        END
    END
