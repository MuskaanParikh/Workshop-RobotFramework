*** Settings ***
# Library    Validator.py
Library    Collections
Library    String

*** Variables ***
${IBAN_REGEX_PATTERN}    ^[A-Z]{2}[0-9]{2}[A-Z0-9]{1,30}$

*** Keywords ***
IBAN Regex Verification
    [Arguments]    ${iban}
    Should Match Regexp    ${iban}    ${IBAN_REGEX_PATTERN}