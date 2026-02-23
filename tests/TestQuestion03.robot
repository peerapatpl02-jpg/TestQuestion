*** Settings ***
Resource    ../variables/config.robot
Library    RequestsLibrary
Library    Collections
Library    JSONLibrary

*** Test Cases ***
TC1 - Create Post (POST)
    [Documentation]    Verify Create Post API
    Create Session    json    ${BASE_URL}    verify=True

    ${body} =    Create Dictionary
    ...    firstName=John
    ...    lastName=Parker
    ...    email=john_pk@gmail.com

    ${response}=    POST On Session    json    ${POSTS}    json=${body}

    Should Be Equal As Integers    ${response.status_code}    201
    Should Be Equal    ${response.reason}    Created
    ${res_json}=    Set Variable    ${response.json()}

    Dictionary Should Contain Key    ${res_json}    firstName
    Dictionary Should Contain Key    ${res_json}    lastName
    Dictionary Should Contain Key    ${res_json}    email

    Should Be Equal As Integers    ${res_json}[id]    101

TC2 - Get Post by ID
    [Documentation]    Verify Get Post by ID API with JSON Schema Validation
    Create Session    json    ${BASE_URL}    verify=True

    ${response}=    GET On Session    json    ${POST_ID_1}
    Should Be Equal As Integers    ${response.status_code}    200
    ${res_json}=    Set Variable    ${response.json()}

    ${schema}=    Create Dictionary
    ...    type = object
    ...    properties = ${None}
    ...    required = ${None}

    ${properties}=    Create Dictionary
    ...    userId = ${None}
    ...    id = ${None}
    ...    title = ${None}
    ...    body = ${None}

    ${userId_schema}=    Create Dictionary    type=integer
    ${id_schema}=        Create Dictionary    type=integer
    ${title_schema}=     Create Dictionary    type=string
    ${body_schema}=      Create Dictionary    type=string

    Set To Dictionary    ${properties}    userId = ${userId_schema}
    Set To Dictionary    ${properties}    id = ${id_schema}
    Set To Dictionary    ${properties}    title = ${title_schema}
    Set To Dictionary    ${properties}    body = ${body_schema}

    ${required}=    Create List    userId    id    title    body

    Set To Dictionary    ${schema}    properties = ${properties}
    Set To Dictionary    ${schema}    required = ${required}

    Validate Json By Schema    ${res_json}    ${schema}
    Should Be Equal As Integers    ${res_json}[id]    1

    Should Be True         ${res_json}[userId] > 0
    Should Not Be Empty    ${res_json}[title]
    Should Not Be Empty    ${res_json}[body]

TC3 - Get Posts List
    [Documentation]    Verify Get Posts List by userId
    Create Session    json    ${BASE_URL}    verify=True
    ${response}=    GET On Session    json    ${USER_POSTS}

    Should Be Equal As Integers    ${response.status_code}    200
    Should Be Equal    ${response.reason}    OK

    ${res_json}=    Set Variable    ${response.json()}
    ${length}=    Get Length    ${res_json}
    Should Be True    ${length} > 0

    FOR    ${index}    IN RANGE    0    5
        ${item}=    Get From List    ${res_json}    ${index}
        Should Be Equal As Integers    ${item}[userId]    1
    END