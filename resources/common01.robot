*** Settings ***
Resource    ../variables/config.robot
Resource    ../Utils/Utils.robot
Library    DateTime

** Keywords ***
Disable Auto Screenshot
    Register Keyword To Run On Failure    NONE

Enter Text Input
    Wait ${LOC_TEXT_INPUT} and input text ${TEXT_INPUT}

Enter Password Input
    Wait ${LOC_PASSWORD} and input text ${TEXT_PASSWORD}

Enter Textarea Input
    Wait ${LOC_TEXTAREA} and input text ${TEXT_TEXTAREA}

Enter Disabled Input
    Element Should Be Disabled    ${LOC_DISABLED}
    Run Keyword And Expect Error    *    Input Text    ${LOC_DISABLED}    ${TEXT_DISABLED}

Enter Readonly Input
    ${readonly}=    Get Element Attribute    ${LOC_READONLY}    readonly
    Should Not Be Empty    ${readonly}
    ${original}=    Get Value    ${LOC_READONLY}
    Run Keyword And Ignore Error    Input Text    ${LOC_READONLY}    Test
    ${current}=    Get Value    ${LOC_READONLY}
    Should Be Equal    ${current}    ${original}

Dropdown Select
    Wait and Click ${LOC_DROPDOWN}
    Select From List By Label    ${LOC_DROPDOWN}    ${TEXT_DROPDOWN}
    ${TEXT_SELECTED}=    Get Selected List Label    ${LOC_DROPDOWN}
    Should Be Equal    ${TEXT_SELECTED}    ${TEXT_DROPDOWN}
    

Dropdown Datalist
    [Arguments]    ${option_value}
    Wait and Click ${LOC_DATALIST}

    Execute JavaScript
    ...    var input = document.querySelector("input[list='my-options']");
    ...    input.value = '${option_value}';
    ...    input.dispatchEvent(new Event('input', {bubbles: true}));
    ...    input.dispatchEvent(new Event('change', {bubbles: true}));
    ...    input.blur();

    Press Keys    name=my-datalist    TAB
    ${value}=    Get Value    name=my-datalist
    Should Be Equal    ${value}    ${option_value}

Uplode_File
    Wait Until Element Is Visible    ${LOC_FILE}
    Choose File    ${LOC_FILE}    ${UPLOAD_FILE}
    ${input_value}=    Get Value    ${LOC_FILE}
    Should Not Be Empty    ${input_value}

Checked and checkbox
    [Arguments]    ${uncheck_locator}    ${check_locator}
    ${is_checked}=    Run Keyword And Return Status
    ...    Checkbox Should Be Selected    ${uncheck_locator}
    IF    ${is_checked}
        Unselect Checkbox    ${uncheck_locator}
    END

    ${is_checked}=    Run Keyword And Return Status
    ...    Checkbox Should Be Selected    ${check_locator}
    IF    not ${is_checked}
        Select Checkbox    ${check_locator}
    END

    Checkbox Should Not Be Selected    ${uncheck_locator}
    Checkbox Should Be Selected        ${check_locator}
    
Verify Default radio
     [Arguments]    ${default_radio_id}    @{other_radio_ids}
    ${is_default}=    Execute JavaScript
    ...    return document.getElementById('${default_radio_id}').defaultChecked;
    Should Be True    ${is_default}
    ...    msg= "${default_radio_id}" ไม่ใช่ Default Radio
    Log     "${default_radio_id}" เป็น Default Radio (defaultChecked = true)
    
    ${is_checked}=    Execute JavaScript
    ...    return document.getElementById('${default_radio_id}').checked;
    Should Be True    ${is_checked}
    ...    msg= "${default_radio_id}" เป็น Default แต่ไม่ได้ถูกเลือก
    Log     "${default_radio_id}" ถูกเลือกอยู่ (checked = true)
    
    FOR    ${radio_id}    IN    @{other_radio_ids}
        ${is_checked}=    Execute JavaScript
        ...    return document.getElementById('${radio_id}').checked;
        Should Not Be True    ${is_checked}
        ...    msg= "${radio_id}" ไม่ควรถูกเลือก แต่ checked = true
        Log     "${radio_id}" ไม่ถูกเลือก (checked = false)
    END

Set Color picker
    ${initial_color}=    Get Value    ${LOC_COLOR}
    Log    Initial color: ${initial_color}

    Execute Javascript    
    ...    document.querySelector("input[type='color']").value = '#ff0000';
    ...    document.querySelector("input[type='color']").dispatchEvent(new Event('input', {bubbles: true}));
    ...    document.querySelector("input[type='color']").dispatchEvent(new Event('change', {bubbles: true}));

    ${color_value}=    Get Value    ${LOC_COLOR}
    Should Be Equal    ${color_value}    ${TEXT_COLOR}

Select Date Picker
    Press keys     ${LOC_DATE}        ${TEXT_DATE}                                     ESC
    ${input_date}=    Get Value    ${LOC_DATE}
    Should Be Equal    ${input_date}    ${TEXT_DATE}
    
Slider Example Range
    Execute Javascript
    ...    var el = document.querySelector("input[name='my-range']");
    ...    el.value = el.max;
    ...    el.dispatchEvent(new Event('input', {bubbles: true}));
    ...    el.dispatchEvent(new Event('change', {bubbles: true}));

    ${value}=    Get Value    ${Loc_EXAMPLE_RANGE}
    Should Be Equal    ${value}    10

Click Submit Button and Verify After Submit
    Wait and Click ${LOC_SUBMIT}
    Wait Until Element Is Visible    ${LOC_RECEIVED}   
    ${timestamp}=    Get Time    epoch
    Capture Page Screenshot    ${EXECDIR}${/}results${/}iamgetest_${timestamp}.png




