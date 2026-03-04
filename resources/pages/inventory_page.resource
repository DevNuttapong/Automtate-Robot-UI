*** Settings ***
Library    Browser

*** Variables ***
${USERNAME_INPUT}    id=user-name
${PASSWORD_INPUT}    id=password
${LOGIN_BUTTON}    id=login-button
${INVENTORY_PAGE_TITLE}    xpath=//span[@class='title']
${btn_add_cart}    id=add-to-cart-
${CART_BADGE}    css=.shopping_cart_badge

*** Keywords ***
Click add to cart button
    [Arguments]    ${productName}
    Click    selector=${btn_add_cart}${productName}   button=left

Verify Cart Item Count
    [Arguments]    ${expectedCount}
    Get Text    ${CART_BADGE}    ==    ${expectedCount}
