*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${NOTIFICATION_LINK}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Nastavení notifikací')]

${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']
${SAVE_BUTTON}    xpath=//button[@type="submit" and @value="notificationOptions" and contains(text(), "Uložit")]