*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${INVOICE_LINK}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Faktury')]

${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']

${LINK_FAKTURY_}            xpath=//inuput[@id='public-link'] 
${INVOICE_PAGE_HEADER}    xpath=//div[contains(@class, "content-header__title")]    
${PUBLICK_INVOICE}    xpath=//i[contains(@class, 'copytoclipboard')]
${INVOICE_FIELD}    xpath=//div[contains(text(), 'Žádné faktury pro platby kartou')]

