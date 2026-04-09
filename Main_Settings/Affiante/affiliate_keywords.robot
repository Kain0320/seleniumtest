*** Settings ***
Library     SeleniumLibrary
Resource    affiliate_locators.robot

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
    
Open Affiliate Program Page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${LINK_AFFILIATE}

Check if alert is visible
    Mouse Over    ${BUTTON_AKTIVATE}
    Wait Until Element Is Visible    ${ALLERT}    10s




