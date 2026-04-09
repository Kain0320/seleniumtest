*** Settings ***
Library     SeleniumLibrary
Resource    add_new_user_locators.robot

*** Keywords ***

OPEN BROWSER AND LOGIN
    Open Browser    ${URL}    chrome
    Login    ${USERNAME}    ${PASSWORD}
    
Login
    [Arguments]    ${USERNAME}    ${PASSWORD}
    Wait Until Element Is Visible    ${LOGIN_FIELD}    10s
    Input Text    ${LOGIN_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Button    ${LOGIN_BUTTON}
    Wait Until Element Is Visible    ${ACCOUNT_IKON}    10s
    
Open Add and Delete Users
    Wait Until Element Is Visible    ${ACCOUNT_IKON}    5s
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${LINK_ADD_NEW_USER}

Click on the Add New User Button
    Click Element    ${ADD_NEW_USER_BUTTON}

Click on Delete User Button
    Click Element    ${DELETE_BUTTON}
    Wait Until Element Is Visible  ${MODAL_WINDOW}    5s
    Click Button    ${OK_BUTTON}
    Wait Until Element Is Not Visible  ${CONFIRMATION_ONKO}    5s
    Reload Page



Add New User
    [Arguments]    ${name}    ${email}    ${role}
    Input Text    id=signature    ${name}
    Input Text    id=email        ${email}
    Wait Until Element Is Visible    id=role    10s
    Select From List By Value    id=role    ${role}
    Click Element    ${ADD_BUTTON}


Verify User Added
    [Arguments]    ${name}
    Reload Page
    Wait Until Page Contains Element    xpath=//strong[normalize-space(text())="Test Uživatel"]    5s
    Page Should Contain   Test Uživatel

Verify User Deleted
    [Arguments]    ${name}
    Page Should Not Contain    ${name}


