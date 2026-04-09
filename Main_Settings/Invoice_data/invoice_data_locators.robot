*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${LINK_INVOICE_DATA}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Fakturační údaje')]

${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']

${URL}             https://tvoje-adresa.cz/fakturace
${FIRM_NAME}     Test Company s.r.o.
${COUNTRY}            Czech Republic [CZK]
${STREET}           Testovací 123
${CITY}           Praha
${PSC}             11000
${IC}              12345678
${DIC}             CZ1234567890
${EMAIL}           test@example.com
${SAVE_BUTTON}    xpath=//button[@id='frm-companyDetailsEdit-submit']