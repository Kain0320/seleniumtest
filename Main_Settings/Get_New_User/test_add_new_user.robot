*** Settings ***
Library         SeleniumLibrary
Resource        add_new_user_keywords.robot
Resource        add_new_user_locators.robot
Suite Setup    Open Browser And Login
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/

*** Test Cases ***
Add and Delete New Users
    [Tags]    pozitive
    Open Add and Delete Users
    Click on the Add New User Button
    Add New User   ${NEW_NAME}    ${VALID_EMAIL}    ${NEW_ROLE}
    Open Add and Delete Users
    Verify User Added    ${NEW_NAME}
    Click on Delete User Button
    Open Add and Delete Users
    Verify User Deleted    ${NEW_NAME}
