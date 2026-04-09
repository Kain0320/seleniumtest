*** Settings ***
Library     SeleniumLibrary
Resource    tariffs_locators.robot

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
    
Open Tariffs Page
    Click Element    ${ACCOUNT_IKON}
    Click Element    ${TARIFFS_LINK}

Check Invoicing Period Selection
    Wait Until Page Contains Element    ${INVOICING_HEADING}    10s
    Element Should Contain              ${INVOICING_HEADING}    Výběr fakturačního období
    Element Should Be Visible           ${PAY_MONTHLY_BTN}
    Element Should Be Visible           ${PAY_QUARTERLY_BTN}
    Element Should Be Visible           ${PAY_SEMIANNUALLY_BTN}
    Element Should Be Visible           ${PAY_YEARLY_BTN}

Check Lite tarriff plan
    Element Should Contain    ${TARIF_LITE_HEADING}      LITE
    Element Should Contain    ${TARIF_LITE_PROJECTS}     5
    Element Should Contain    ${TARIF_LITE_KEYWORDS}     7500
    Element Should Contain    ${TARIF_LITE_PRICE}        3 337
    Element Should Be Visible    ${TARIF_LITE_BUTTON}

Check changing price with different payment period
    [Arguments]    ${button_locator}    ${expected_price}
    Click Element    ${button_locator}
    Wait Until Page Contains Element    ${PLAN_LITE_PRICE}    5s
    ${price}=    Get Text    ${PLAN_LITE_PRICE}
    Should Contain    ${price}    ${expected_price}


