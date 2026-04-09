*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${LINK_AFFILIATE}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Affiliate program')]

${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']

${ALLERT}          xpath=//div[contains(@class, 'collabim-tooltip') and @data-toggle='tooltip']
${BUTTON_AKTIVATE}    xpath=//a[contains(concat( " ", @class, " " ), concat( " ", "btn-addon-position-disabled", " " ))]
${POLE_BALICEK}          xpath=//div//*+[contains(concat( " ", @class, " " ), concat( " ", "alert-success", " " ))]//*[contains(concat( " ", @class, " " ), concat( " ", "alert-warning", " " ))]

