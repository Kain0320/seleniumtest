*** Settings ***
Library         SeleniumLibrary
Resource        invoice_data_keywords.robot
Resource        invoice_data_locators.robot
Suite Setup    OPEN BROWSER AND LOGIN
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/

*** Test Cases ***
Fill and save invoice data
    [Tags]    poziive
    Open Invoice data Page
    Fill invoice data
    Save and verify successful save