*** Settings ***
Library         SeleniumLibrary
Resource        KEYS_keywords.robot
Resource        KEYS_locators.robot
Suite Setup    OPEN BROWSER AND LOGIN
Suite Teardown    Close Browser


*** Variables ***
${URL}    https://tester6.oncollabim.com/

*** Test Cases ***

Add New Keyword to Project and check if it is added
    Add Keyword    testovaci-klicove-slovo
    Check that keyword is aded  testovaci-klicove-slovo


Delete Keyword from the Project and check if it is deleted
    Delete Keyword    testovaci-klicove-slovo
    Check that keyword is deleted   testovaci-klicove-slovo
                                    


Show suggestions to the word
    Add Suggested Keyword
    


