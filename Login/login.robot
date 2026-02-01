*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${URL}            https://www.saucedemo.com/
${BROWSER}        edge

*** Test Cases ***
TC_01_Login_Pass
    [Documentation]    ทดสอบการ Login (Pass)
    Open Browser       ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=login-button
    Input Text         id=user-name   standard_user
    Input Text         id=password    secret_sauce
    Click button       id=login-button
    Wait Until Element Is Visible   id=root
    Close Browser

TC_02_Login_Failed
    [Documentation]    ทดสอบการ Login (Failed)
    Open Browser       ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=login-button
    Input Text         id=user-name   locked_out_user
    Input Text         id=password    secret_sauce
    Click button       id=login-button
    Wait Until Page Contains   Sorry, this user has been locked out.
    Close Browser