*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
TC_01_Create_Post_Pass
    [Documentation]    ทดสอบการ Create Post (Pass)
    Create Session    api    ${BASE_URL}
    ${body}=    Create Dictionary
    ...    title=robot framework
    ...    body=api testing
    ...    userId=1

    ${resp}=    POST On Session    api    /posts    json=${body}

    Should Be Equal As Integers    ${resp.status_code}    201
    Log    ${resp.json()}

TC_02_Get_Post(id)_Pass
    [Documentation]    ทดสอบการ Get Post By Id (Pass)
    Create Session    api    ${BASE_URL}

    ${resp}=    GET On Session    api    /posts/1

    Should Be Equal As Integers    ${resp.status_code}    200
    Should Be Equal As Integers    ${resp.json()['id']}     1

TC_03_Update_Post(id)_Pass
    [Documentation]    ทดสอบการ Update Post By Id (Pass)
    Create Session    api    ${BASE_URL}
    ${body}=    Create Dictionary
    ...    id=1
    ...    title=updated title
    ...    body=updated body
    ...    userId=1

    ${resp}=    PUT On Session    api    /posts/1     json=${body}

    Should Be Equal As Integers    ${resp.status_code}    200
    Log    ${resp.json()}

TC_04_Delete_Post(id)_Pass
    [Documentation]    ทดสอบการ Delete Post By Id (Pass)
    Create Session    api    ${BASE_URL}

    ${resp}=    DELETE On Session    api    /posts/1

    Should Be Equal As Integers    ${resp.status_code}    200