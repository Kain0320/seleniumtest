*** Settings ***
Library     SeleniumLibrary
Resource    accout_settings_locators.robot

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
    
Open Account Settings Page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${LINK_ACC_SET}


Fill New Account Address
    Input Text    ${FIELD_NEW_ADRESS}   ${ARG_TEST1}
    Click Button  ${BUTTON_CONFIRM}
    Handle Alert
    Login    ${USERNAME}    ${PASSWORD}

Change Account Address Again
    Input Text    ${FIELD_NEW_ADRESS}   ${ARG_TEST2}
    Click Button  ${BUTTON_CONFIRM}
    Handle Alert
    Login    ${USERNAME}    ${PASSWORD}
Check New Account Address first time 
    Open Account Settings Page
    [Arguments]  ${ARG_TEST1}  ${ARG_TEST2}
    Wait Until Element Is Visible    ${FIELD_NEW_ADRESS}    10s 
    ${TEXT}    Get Value    ${FIELD_NEW_ADRESS}
    Should Be Equal As Strings     

Check New Account Address second time
    Open Account Settings Page
    Wait Until Element Is Visible    ${FIELD_NEW_ADRESS}    10s 
    ${TEXT}    Get Value    ${FIELD_NEW_ADRESS}
    Should Be Equal As Strings    ${TEXT}    firosy




