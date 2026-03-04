*** Settings ***
Library    Browser

Variables    ../resources/data/data.json
Resource    ../resources/common.resource
Resource    ../resources/flows/login_flow.resource
Resource    ../resources/pages/inventory_page.resource


*** Test Cases ***
User Can Login Successfully
    [Documentation]    ทดสอบว่าผู้ใช้สามารถล็อกอินได้
    [Tags]             smoke    login

    # Test Steps
    Log To Console    \n---> กำลังทดสอบเคส: ${USERS.standard_user.testcaseName}
    [Setup]    Open Shopping Website
    Login To System    ${USERS.standard_user.username}    ${USERS.standard_user.password}
    IF    "${USERS.standard_user.status}" == "success"
        Verify Inventory Page Is Loaded
        FOR    ${item}    IN    @{PRODUCT.name}
            Click add to cart button    ${item}
        END
        Verify Cart Item Count    ${USERS.standard_user.expected_count}
    ELSE IF    "${USERS.standard_user.status}" == "failed"
        Verify Login Error Message    ${USERS.standard_user.expected_error}
    END
    [Teardown]    Close Shopping Website
    
User Can Login Failed
    [Documentation]    ทดสอบว่าผู้ใช้ไม่สามารถล็อกอินได้
    [Tags]             smoke    login

    # Test Steps
    Log To Console    \n---> กำลังทดสอบเคส: ${USERS.locked_out_user.testcaseName}
    [Setup]    Open Shopping Website
    Login To System    ${USERS.locked_out_user.username}    ${USERS.locked_out_user.password}
    IF    "${USERS.locked_out_user.status}" == "success"
        Verify Inventory Page Is Loaded
        FOR    ${item}    IN    @{PRODUCT.name}
                Click add to cart button    ${item}
            END
            Verify Cart Item Count    ${USERS.locked_out_user.expected_count}
        ELSE IF    "${USERS.locked_out_user.status}" == "failed"
            Verify Login Error Message    ${USERS.locked_out_user.expected_error}
        END
    [Teardown]    Close Shopping Website