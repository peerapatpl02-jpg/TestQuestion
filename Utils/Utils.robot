** Keywords ***
Open Browsers
    [Arguments]    ${locator}
    Open Browser   ${locator}    chrome
    Maximize Browser Window

Wait and Click ${element}
    Wait Until Element Is Visible    ${element}   
    Click Element    ${element}

Wait ${element} and input text ${text}
    Wait Until Element Is Visible    ${element}    
    Input Text    ${element}    ${text}



