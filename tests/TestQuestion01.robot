*** Settings ***
Library    SeleniumLibrary
Suite Setup    Disable Auto Screenshot
Resource    ../resources/common01.robot

*** Test Cases ***
Test Question 01
    Open Browsers    ${URL_selenium}
    Enter Text Input
    Enter Password Input
    Enter Textarea Input
    Enter Disabled Input
    Enter Readonly Input
    Dropdown Select
    Dropdown Datalist    ${TARGET_TEXT}
    Uplode_File
    Checked and checkbox    ${LOC_CHECKED}    ${LOC_DEFAULT_CHECK}
    Verify Default radio    ${LOC_DEFAULT_RADIO}    ${LOC_OTHER_RADIO}
    Set Color picker
    Select Date Picker
    Slider Example Range
    Click Submit Button and Verify After Submit
    Close Browser