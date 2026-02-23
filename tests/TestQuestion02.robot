*** Settings ***
Library    SeleniumLibrary
Resource    ../resources/common02.robot

*** Test Cases ***
Test Question 02
    Open Browsers    ${URL_demoqa}
    Verify the table contains 3 rows
    Loop through all rows and verify every Email
    Add 1 new record
    Verify Record Matches    ${TEXT_FIRST_NAME}    ${TEXT_LAST_NAME}    ${TEXT_INPUT_EMAIL}    ${TEXT_INPUT_AGE}    ${TEXT_INPUT_SALARY}    ${TEXT_INPUT_DEPARTMENT}
    Clear the search filter
    Loop through the table and check Age
    Close Browser