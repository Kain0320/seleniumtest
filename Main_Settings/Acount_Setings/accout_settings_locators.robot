*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}         xpath=//div[contains(@class, 'account-chip__button')]
${LINK_ACC_SET}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Nastavení účtu')]
${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']



${XPATH_INPUT}    //div[@class="filter-component""]
${FIELD_NEW_ADRESS}    //input[@id="frm-siteAddress-siteAddress"]
${BUTTON_CONFIRM}   //button[contains(text(),"Změnit adresu účtu")]
${ARG_TEST1}    godhundod
${ARG_TEST2}    firosy