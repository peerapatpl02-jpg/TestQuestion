*** Settings ***
Resource    ../variables/config.robot
Resource    ../Utils/Utils.robot

** Keywords ***
Verify the table contains 3 rows
    Wait and Click ${LOC_Click_Element}
    Wait and Click ${LOC_Click_Webtable}
    Wait Until Element Is Visible    ${LOC_Btn_Add}
    ${row_count}=    Get Element Count    ${LOC_TABLE_ROWS}
    Should Be Equal As Integers    ${row_count}    3

Loop through all rows and verify every Email
    @{emails}=    Get WebElements    ${LOC_TBODY_ROWD}

    FOR    ${email_element}    IN    @{emails}
        ${email}=    Get Text    ${email_element}
        Should End With    ${email}    ${TEXT_CHACK_EMAIL}
    END

Add 1 new record
    Wait and Click ${LOC_Btn_Add}
    Wait ${LOC_INPUT_FIRST_NAME} and input text ${TEXT_FIRST_NAME}
    Wait ${LOC_INPUT_LAST_NAME} and input text ${TEXT_LAST_NAME}
    Wait ${LOC_INPUT_EMAIL} and input text ${TEXT_INPUT_EMAIL}
    Wait ${LOC_INPUT_AGE} and input text ${TEXT_INPUT_AGE}
    Wait ${LOC_INPUT_SALARY} and input text ${TEXT_INPUT_SALARY}
    Wait ${LOC_INPUT_DEPARTMENT} and input text ${TEXT_INPUT_DEPARTMENT}

    Wait and Click ${LOC_Btn_Submit}
    Log To Console   ${TEXT_INPUT_EMAIL}
    Element Should Be Visible    xpath=//table//td[text()='${TEXT_INPUT_EMAIL}']

Verify Record Matches
    [Arguments]    ${first}    ${last}    ${email}    ${age}    ${salary}    ${dept}

    Wait ${LOC_SEARCH_BOX} and input text ${TEXT_INPUT_EMAIL}

    ${actual_first}=    Get Text    ${LOC_TBODY_ROWA}
    ${actual_last}=     Get Text    ${LOC_TBODY_ROWB}
    ${actual_age}=      Get Text    ${LOC_TBODY_ROWC}
    ${actual_email}=    Get Text    ${LOC_TBODY_ROWD}
    ${actual_salary}=   Get Text    ${LOC_TBODY_ROWE}
    ${actual_dept}=     Get Text    ${LOC_TBODY_ROWF}

    Should Be Equal    ${actual_first}    ${first}
    Should Be Equal    ${actual_last}     ${last}
    Should Be Equal    ${actual_email}    ${email}
    Should Be Equal    ${actual_age}      ${age}
    Should Be Equal    ${actual_salary}   ${salary}
    Should Be Equal    ${actual_dept}     ${dept}

Clear the search filter 
    Wait and Click ${LOC_SEARCH_BOX}
    ${element}=      Get WebElement    ${LOC_SEARCH_BOX}

    Execute Javascript
    ...    var nativeInputValueSetter = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, 'value').set;
    ...    nativeInputValueSetter.call(arguments[0], '');
    ...    arguments[0].dispatchEvent(new Event('input', { bubbles: true }));
    ...    ARGUMENTS    ${element}

    ${value}=    Get Value    ${LOC_SEARCH_BOX}
    Log To Console    Search box after clear: '${value}'
    Should Be Empty    ${value}

Loop through the table and check Age
    ${rows}=    Get Element Count    xpath=//table//tbody/tr
    FOR    ${i}    IN RANGE    1    ${rows}+1
        ${age}=    Get Text    xpath=//table//tbody/tr[${i}]/td[3]
        IF    '${age}' == '45'
            Click Element
            ...    xpath=//table//tbody/tr[td[3]='45']//span[contains(@id,'delete-record')]
            BREAK
        END
    END