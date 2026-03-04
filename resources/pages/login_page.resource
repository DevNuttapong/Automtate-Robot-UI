*** Settings ***
Library    Browser

Resource    ../common.resource

*** Variables ***
${USERNAME_INPUT}    id=user-name
${PASSWORD_INPUT}    id=password
${LOGIN_BUTTON}    id=login-button
${INVENTORY_PAGE_TITLE}    xpath=//span[@class='title']
${ERROR_MESSAGE}    xpath=//h3[@data-test='error']

*** Keywords ***
Fill User Form
    [Arguments]    ${username}
    Type Text    ${USERNAME_INPUT}    ${username}

Fill Password Form
    [Arguments]    ${password}
    Type Text    ${PASSWORD_INPUT}    ${password}

Submit Login Form
    Click    ${LOGIN_BUTTON}

Verify Inventory Page Is Loaded
    Get Url    ==    ${BASE_URL}inventory.html
    Get Text    ${INVENTORY_PAGE_TITLE}    ==    Products

Verify Login Error Message
    [Arguments]    ${expected_error}
    Get Text    ${ERROR_MESSAGE}    ==    ${expected_error}