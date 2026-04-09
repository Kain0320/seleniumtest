*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]
${TARIFFS_LINK}     xpath=//a[contains(@class, 'account-chip-dropdown__link') and contains(text(), 'Nastavení tarifu')]

${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']


${INVOICING_HEADING}          xpath=//div[contains(@class, 'card-component__header-text') and contains(text(), 'Výběr fakturačního období')]
${PAY_MONTHLY_BTN}           xpath=//a[contains(text(), 'Měsíčně')]
${PAY_QUARTERLY_BTN}         xpath=//a[contains(text(), 'Kvartálně')]
${PAY_SEMIANNUALLY_BTN}      xpath=//a[contains(text(), 'Pololetně')]
${PAY_YEARLY_BTN}            xpath=//a[contains(text(), 'Ročně')]
${PLAN_LITE_PRICE}           xpath=(//strong[contains(text(), 'Kč')])[1]

${TARIF_LITE_HEADING}         xpath=//h3[a[@id="plan52"] and contains(text(), "LITE")]
${TARIF_LITE_PROJECTS}        xpath=//a[@id="plan52"]/../../p
${TARIF_LITE_KEYWORDS}        xpath=//a[@id="plan52"]/../../p
${TARIF_LITE_CREDITS}         xpath=//a[@id="plan52"]/../../p
${TARIF_LITE_PRICE}           xpath=//div[@class="pricing pdt-10"]//strong[contains(text(), 'Kč')]
${TARIF_LITE_BUTTON}          id=frm-planChange-switchToPlan52

