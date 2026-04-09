*** Settings ***
Library         SeleniumLibrary
Resource        tariffs_keywords.robot
Resource        tariffs_locators.robot
Suite Setup    Open Browser And Login
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/

*** Test Cases ***
Add New User
    [Tags]    pozitive
    Open Tariffs Page
    Check Invoicing Period Selection
    Check Lite tarriff plan
    Check changing price with different payment period   ${PAY_MONTHLY_BTN}         598
    Check changing price with different payment period   ${PAY_QUARTERLY_BTN}       1 704
    Check changing price with different payment period    ${PAY_SEMIANNUALLY_BTN}    3 337
    Check changing price with different payment period    ${PAY_YEARLY_BTN}          6 458
