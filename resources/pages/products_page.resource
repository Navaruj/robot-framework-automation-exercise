*** Settings ***
Documentation    Keywords and locators for product search and product selection.
Library          SeleniumLibrary

*** Variables ***
${SEARCH_INPUT}            id=search_product
${SEARCH_BUTTON}           id=submit_search
${SEARCH_RESULTS_HEADING}   xpath=//h2[contains(@class,"title") and normalize-space(.)="Searched Products"]
${VIEW_CART_LINK}           css=#cartModal a[href="/view_cart"]

*** Keywords ***
Search For Product
    [Arguments]    ${product_name}
    Wait Until Element Is Visible    ${SEARCH_INPUT}
    Input Text    ${SEARCH_INPUT}    ${product_name}
    Click Button    ${SEARCH_BUTTON}
    Wait Until Element Is Visible    ${SEARCH_RESULTS_HEADING}

Search Results Should Contain Product
    [Arguments]    ${product_name}
    ${product}=    Set Variable    xpath=//div[contains(@class,"productinfo")]//p[normalize-space(.)="${product_name}"]
    Wait Until Element Is Visible    ${product}

Add Product To Cart By Id
    [Arguments]    ${product_id}
    ${product_card}=    Set Variable    xpath=(//div[contains(@class,"product-image-wrapper")][.//a[@data-product-id="${product_id}"]])[1]
    ${add_button}=     Set Variable    xpath=(//div[contains(@class,"product-overlay")]//a[@data-product-id="${product_id}"])[1]
    Scroll Element Into View    ${product_card}
    Mouse Over    ${product_card}
    Wait Until Element Is Visible    ${add_button}
    Click Element    ${add_button}
    Wait Until Element Is Visible    css=.modal-content

Open Cart From Confirmation Modal
    Click Element    ${VIEW_CART_LINK}
    Wait Until Location Contains    /view_cart
