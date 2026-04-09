*** Settings ***
Library     SeleniumLibrary
Resource    personal_data_locators.robot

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
    
Open personal data page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${LINK_PERSONAL_DATA}

Fill name field
    [Arguments]    ${name}
    Input Text     ${NAME_FIELD}    ${name}

Fill phone field
    [Arguments]    ${phone}
    Input Text     ${PHONE_FIELD}    ${phone}

Fill email field
    [Arguments]    ${email}
    Input Text     ${EMAIL_FIELD}    ${email}

Click save button
    Click Button    ${SAVE_BUTTON}

Inspect name is what is expected
    [Arguments]    ${ocekavana}
    Element Attribute Value Should Be    ${NAME_FIELD}    value    ${ocekavana}

Inspect phone is what is expected
    [Arguments]    ${ocekavana}
    Element Attribute Value Should Be    ${PHONE_FIELD}    value    ${ocekavana}

##Inspect email is getting error
   ## Element Should Be Visible    ${EMAIL_ERROR}
