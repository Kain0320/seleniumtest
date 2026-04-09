*** Settings ***
Library         SeleniumLibrary
Resource        invoice_keywords.robot
Resource        invoice_locators.robot
Suite Setup    OPEN BROWSER AND LOGIN
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/

*** Test Cases ***
Test that invoice page dont have any invoice
    [Tags]    negative
    Open Invoice Page
    Verify Invoice Page Loaded
    Kopy link of invoice
    Verify no invoice   
    
    

    