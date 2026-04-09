*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${LINK_ADD_NEW_USER}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Správa uživatelů účtu')]
${CHYBA_EMAILU}           xpath=//div[ contains(text(), 'E-mailová adresa není platná') and contains(@class, 'error-message') ]
${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']
${ADD_NEW_USER_BUTTON}    xpath=//a[contains(@class, 'content-header-button')]
${VALID_EMAIL}       test.use142@valid.com
${NEW_NAME}          Test Uživatel
${NEW_ROLE}          2  # 2 = administrator
${PROJECT_NAME}      rezka.ag
${SIGNATURE_FIELD}    id=signature
${EMAIL_FIELD}        id=email
${ROLE_DROPDOWN}      id=role
${ADD_BUTTON}    xpath=//button[contains(text(), 'Přidat uživatele')]
${DELETE_BUTTON}    xpath=//a[@data-toggle="modal" and contains(@data-target, "#delete")]
${MODAL_WINDOW}     xpath=//div[contains(@class, "modal-content")]//h5[contains(text(), "Remove user")]
${OK_BUTTON}        xpath=//button[contains(@class, "btn-danger") and contains(text(), "Smazat")]
${CONFIRMATION_ONKO}    xpath=//div[contains(@class, "alert") and contains(text(), "Uživatel byl smazán")]  
${IKONA_yes}           xpath=//div[contains(@class, "alert-success") and contains(text(), "Profil uživatele") and contains(text(), "byl aktualizován")]
 