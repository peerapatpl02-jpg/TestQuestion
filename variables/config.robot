*** Variables ***
${BROWSER}    chrome
${URL_selenium}        https://www.selenium.dev/selenium/web/web-form.html
${URL_demoqa}    https://demoqa.com/
${BASE_URL}        https://jsonplaceholder.typicode.com
${POSTS}           /posts
${POST_ID_1}       /posts/1
${USER_POSTS}      /posts?userId=1   
${UPLOAD_FILE}    ${EXECDIR}${/}datatests${/}data01.png

${TEXT_INPUT}        Entro QA
${TEXT_PASSWORD}     P@ssw0rd!
${TEXT_TEXTAREA}     This is a test textarea input.
${TEXT_DISABLED}     Test Disabled Input
${TEXT_READONLY}     Test Readonly Input
${TEXT_DROPDOWN}     One
${TARGET_TEXT}    Chicago
${TEXT_COLOR}       \#ff0000
${TEXT_DATE}        02/14/2026

${TEXT_CHACK_EMAIL}    @example.com
${TEXT_FIRST_NAME}    Peerapat
${TEXT_LAST_NAME}     Limsroypeth
${TEXT_INPUT_EMAIL}    Peerapatpl01@example.com
${TEXT_INPUT_AGE}    24
${TEXT_INPUT_SALARY}    30000
${TEXT_INPUT_DEPARTMENT}    AutoamteAIS    

${LOC_TEXT_INPUT}    id=my-text-id
${LOC_PASSWORD}      name=my-password
${LOC_TEXTAREA}      name=my-textarea
${LOC_DISABLED}      name=my-disabled
${LOC_READONLY}      name=my-readonly
${LOC_DROPDOWN}      name=my-select
${LOC_DATALIST}      name=my-datalist
${LOC_FILE}          name=my-file
${LOC_CHECKED}       id=my-check-1
${LOC_DEFAULT_CHECK}     id=my-check-2
${LOC_DEFAULT_RADIO}     my-radio-1
${LOC_OTHER_RADIO}       my-radio-2
${LOC_COLOR}         //input[@name='my-colors']
${LOC_DATE}          name=my-date
${Loc_EXAMPLE_RANGE}    name=my-range
${LOC_SUBMIT}       xpath=//button[contains(@class,'btn-outline-primary')]
${LOC_RECEIVED}     //p[@id='message']

${LOC_Click_Element}    //div[@class='home-body']//a[1]
${LOC_Click_Webtable}    xpath=//span[normalize-space()='Web Tables']
${LOC_Btn_Add}    //button[@id='addNewRecordButton']
${LOC_TABLE_ROWS}    xpath=//table//tbody/tr
${LOC_TBODY_ROWA}    xpath=//table//tbody/tr/td[1]
${LOC_TBODY_ROWB}    xpath=//table//tbody/tr/td[2]
${LOC_TBODY_ROWC}    xpath=//table//tbody/tr/td[3]
${LOC_TBODY_ROWD}    xpath=//table//tbody/tr/td[4]
${LOC_TBODY_ROWE}    xpath=//table//tbody/tr/td[5]
${LOC_TBODY_ROWF}    xpath=//table//tbody/tr/td[6]
${LOC_INPUT_FIRST_NAME}    id=firstName
${LOC_INPUT_LAST_NAME}     id=lastName
${LOC_INPUT_EMAIL}     id=userEmail
${LOC_INPUT_AGE}       id=age
${LOC_INPUT_SALARY}    id=salary
${LOC_INPUT_DEPARTMENT}    id=department
${LOC_Btn_Submit}    //button[@id='submit']
${LOC_SEARCH_BOX}    //input[@id='searchBox']

