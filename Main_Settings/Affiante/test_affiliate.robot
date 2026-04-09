*** Settings ***
Library         SeleniumLibrary
Resource        affiliate_keywords.robot
Resource        affiliate_locators.robot
Suite Setup    OPEN BROWSER AND LOGIN
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/


*** Test Cases ***
Test if alert is visible when try to activate package
    [Tags]    pozitive
    Open Affiliate Program Page
    Check if alert is visible

    

    