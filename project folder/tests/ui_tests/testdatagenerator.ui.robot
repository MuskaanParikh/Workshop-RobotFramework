*** Settings ***
Resource    ../../resources/config/config.robot
Resource    ../../resources/ui_components/testdatagenerator_page.robot
Resource    ../../resources/utils/verificator.robot
Test Setup    Open Testdatagenerator in New Browser Window    1

*** Test Cases ***
TEST GENERATE 1 IBAN NUMBER OF BELGIUM
    ${result}=    Generate IBAN number    amount=1    country=Belgium
    FOR     ${iban}     IN     @{result}
        Log    Verify IBAN: ${iban}
        IBAN Regex Verification    iban=${iban}
    END


TEST GENERATE 5 IBAN NUMBER OF Spain
    ${result}=    Generate IBAN number    amount=5    country=Spain
    FOR     ${iban}     IN     @{result}
        Log    Verify IBAN: ${iban}
        IBAN Regex Verification    iban=${iban}
    END