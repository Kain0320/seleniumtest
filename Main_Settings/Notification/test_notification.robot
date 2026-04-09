*** Settings ***
Library         SeleniumLibrary
Resource        notification_keywords.robot
Resource        notification_locators.robot
Suite Setup    OPEN BROWSER AND LOGIN
Suite Teardown    Close Browser
*** Variables ***
${URL}    https://tester6.oncollabim.com/


*** Test Cases ***
Zapnutí notifikací
    [Tags]    pozitivni
    Open notification page
    Enable notifications
    Save
    Wait Until Element Is Visible   xpath=//div[@id='anchorNotifications']    10s

Vypnutí notifikací
    [Tags]     negativni
    Open notification page
    Deactivate notifications
    Save
    Wait Until Element Is Not Visible   xpath=//div[@id='frm-notifications-collabimBell-projectProblemType']    10s
    