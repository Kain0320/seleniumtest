*** Settings ***
Library     SeleniumLibrary
Resource    notification_locators.robot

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


Open notification page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${NOTIFICATION_LINK}


Enable notifications
    Wait Until Element Is Visible    xpath=//div[@id='anchorNotifications']    5s
    ${is_checked}=    Get Element Attribute    xpath=//input[@id='frm-notifications-email-otaDone']    checked

Deactivate notifications
    Wait Until Element Is Visible    xpath=//div[@id='anchorNotifications']    5s
    ${is_checked}=    Get Element Attribute    xpath=//input[@id='frm-notifications-collabimBell-projectProblemType']    checked

Save
    Click Button    ${SAVE_BUTTON}



