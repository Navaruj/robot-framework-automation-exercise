*** Settings ***
Documentation    Keywords and locators for cart verification.
Library          SeleniumLibrary

*** Keywords ***
Cart Should Contain Product
    [Arguments]    ${product_id}    ${product_name}
    ${cart_row}=    Set Variable    id=product-${product_id}
    Wait Until Element Is Visible    ${cart_row}
    Element Should Contain    ${cart_row}    ${product_name}
