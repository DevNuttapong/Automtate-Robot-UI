*** Settings ***
Library    Browser

Resource    ../pages/login_page.resource

*** Keywords ***
Login To System
    [Arguments]    ${username}    ${password}
    Fill User Form    ${username}
    Fill Password Form    ${password}
    Submit Login Form
