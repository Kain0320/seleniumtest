*** Settings ***
Library     SeleniumLibrary
Resource    invoice_locators.robot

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
    
Open Invoice Page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${INVOICE_LINK}

Verify Invoice Page Loaded
    Wait Until Element Is Visible    ${INVOICE_PAGE_HEADER}    10s
    Element Should Contain    ${INVOICE_PAGE_HEADER}           Test Company s.r.o.

Kopy link of invoice
    Click Element    ${PUBLICK_INVOICE}
  

Verify no invoice
    Wait Until Element Is Visible    ${INVOICE_FIELD}    10s
    Element Should Contain    ${INVOICE_FIELD}           Žádné faktury pro platby kartou
##dava chybu ze neni videt text jenom ""