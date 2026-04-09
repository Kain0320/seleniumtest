*** Settings ***
Library         SeleniumLibrary
Resource        account_settings_keywords.robot
Resource        accout_settings_locators.robot
Suite Setup    Open Browser And Login
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/

*** Test Cases ***
Change Account Settings once and second and verify it changes
    [Tags]    pozitive
    Open Account Settings Page
    Fill New Account Address
    Check New Account Address  
    Change Account Address Again
    Check New Account Address second time
