*** Settings ***
Library         SeleniumLibrary
Resource        personal_data_keywords.robot
Resource        personal_data_locators.robot
Suite Setup     OPEN BROWSER AND LOGIN
Suite Teardown  Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/


*** Test Cases ***

Testing name , phone and email
    [Tags]   pozitive
    Open personal data page
    Fill name field    Tester Testovací
    Fill phone field    +420123456789
    Fill email field    neplatny-email
    Click save button
    Reload Page
    Inspect name is what is expected    Tester Testovací
    Inspect phone is what is expected    +420123456789
