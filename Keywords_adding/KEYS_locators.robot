*** Variables ***
${URL}    https://tester6.oncollabim.com/
${BROWSER}        headlesschrome    
${ACCOUNT_IKON}             xpath=//div[contains(@class, 'account-chip__button')]

${USERNAME}    kain642796@gmail.com
${PASSWORD}    Alina20040320
${LOGIN_FIELD}    xpath=//input[@id='frm-loginForm-email']
${PASSWORD_FIELD}    xpath=//input[@id='frm-loginForm-password']
${LOGIN_BUTTON}    xpath=//button[@id='frm-loginForm-submit']

${LINK_PROJECTS}    https://tester6.oncollabim.com/project/242973
${ADD_KEYWORD_BTN}           xpath=//a[contains(@class, "content-header-button") and contains(@class, "btn-primary") and contains(.//div, "Přidat klíčová slova")]
${KEYWORD_INPUT}             xpath=//textarea[@id='keywordsSave_keywords']
${SAVE_KEYWORD_BTN}          xpath=//button[contains(text(), "Uložit")]
${SUGGESTIONS_BTN}           xpath=//a[contains(@class, "nav-item") and contains(@id, "nav-suggestions-tab")]

${ADD_SUGGESTED_BTN}         xpath=//button[contains(text(), "Přidat do projektu")]
${FILTER_INPUT}              xpath=//input[@placeholder='Hledat']
${KEYWORDS}             xpath=//a[contains(@class, "menu-item") and .//div[normalize-space(text())="Klíčová slova"]]
${OVERWIEW_KEYWORDS}      xpath=//div[contains(@class, "menu-item__label") and normalize-space(text())="Přehled"]
${DELETE_IKON}             xpath=//tr[.//text()[normalize-space(.)="testovaci-klicove-slovo"]]//button[contains(@class, "btn-delete-keyword")]
${NAVRH_AREA}             xpath=//div[@id="keywords"]
${SUGGESTED_KEYWORDS_BTN}    xpath=//a[contains(@class, "limiter-suggested-keywords-button") and contains(text(), "Získat návrhy klíčových slov")]
${GETTED_SUGGESTED_KEYWORDS}    xpath=//h5[contains(@class, "card-header") and contains(text(), "Nalezená slova")]
${GO_TO_OVERVIEW}      xpath=//a[contains(@class, 'content-header-button')]
${MAIN_MENU}            xpath=//a[contains(@class, "menu-item") and .//div[normalize-space(text())="Hlavní přehled"]]
