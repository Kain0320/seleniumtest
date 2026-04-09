*** Settings ***
Library     SeleniumLibrary
Resource    invoice_data_locators.robot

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
    
Open Invoice data Page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${LINK_INVOICE_DATA}

Fill invoice data
    Input Text    id=frm-companyDetailsEdit-name         ${FIRM_NAME}
    Select From List By Label    id=frm-companyDetailsEdit-country    ${COUNTRY}
    Input Text    id=frm-companyDetailsEdit-street       ${STREET}
    Input Text    id=frm-companyDetailsEdit-city         ${CITY}
    Input Text    id=frm-companyDetailsEdit-zip          ${PSC}
    Input Text    id=frm-companyDetailsEdit-ic           ${IC}
    Input Text    id=frm-companyDetailsEdit-dic          ${DIC}
    Input Text    id=frm-companyDetailsEdit-invoiceEmail       ${EMAIL}

Save and verify successful save
    Click Button   ${SAVE_BUTTON}
    Wait Until Element Contains    xpath=//div[contains(@class, "alert-success")]    Váš účet byl aktualizován    10s

