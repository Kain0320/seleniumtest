*** Variables ***
${BROWSER}        headlesschrome    
${URL}           https://hlib.oncollabim.com/
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${LINK_PERSONAL_DATA}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Osobní údaje')]
${NAME_FIELD}             xpath=//input[@id='signature']
${PHONE_FIELD}           xpath=//input[@id='phoneNumber']
${EMAIL_FIELD}             xpath=//input[@id='email']
${SAVE_BUTTON}          xpath=//button[contains(text(), 'Uložit')]
${EMAIL_ERROR}           xpath=//div[ contains(text(), 'E-mailová adresa není platná') and contains(@class, 'error-message') ]
${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']