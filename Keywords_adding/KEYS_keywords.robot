*** Settings ***
Library     SeleniumLibrary
Resource    KEYS_locators.robot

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


Add Keyword
    [Arguments]    ${keyword}
    Wait Until Element Is Visible    ${ADD_KEYWORD_BTN}    timeout=10s
    Click Element    ${ADD_KEYWORD_BTN}
    Input Text    ${KEYWORD_INPUT}    ${keyword}
    Click Button    ${SAVE_KEYWORD_BTN}
Check that keyword is aded
    [Arguments]    ${keyword} 
    Wait Until Element Is Visible   ${GO_TO_OVERVIEW }  5s
    Click Element   ${GO_TO_OVERVIEW}
    Page Should Contain    text=${keyword}


Delete Keyword
    [Arguments]    ${keyword}
    Click Button   ${DELETE_IKON}
    Handle Alert    accept
Check that keyword is deleted
    [Arguments]    ${keyword} 
    Reload Page
    Page Should Not Contain    text=${keyword}


Add Suggested Keyword
    Wait Until Element Is Visible    ${MAIN_MENU}    10s
    Click Element    ${MAIN_MENU}
    Wait Until Element Is Visible    ${ADD_KEYWORD_BTN}    timeout=10s
    Click Element    ${ADD_KEYWORD_BTN}
    Click Element   ${SUGGESTIONS_BTN}
    Wait Until Element Is Visible    xpath=//input[@id="keywords"]    3s
    Click Element   id=keywords
    Input Text    id=keywords    test-slovo
    Click Element   ${SUGGESTED_KEYWORDS_BTN}
    Wait Until Page Contains Element   ${GETTED_SUGGESTED_KEYWORDS}




