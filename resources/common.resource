*** Settings ***
Library    Browser

*** Variables ***
${BROWSER}    chromium
${BASE_URL}   https://www.saucedemo.com/ 

*** Keywords ***
Open Shopping Website
    New Browser    ${BROWSER}    headless=false    args=["--start-maximized"]
    New Context    viewport=${None}
    New Page       ${BASE_URL}

Close Shopping Website
    Close Browser