*** Settings ***
Documentation    Keywords and locators for the Automation Exercise home page.
Library          SeleniumLibrary

*** Variables ***
${HOME_NAV_PRODUCTS}       css=a[href="/products"]
${HOME_NAV_LOGIN}          css=a[href="/login"]
${HOME_FEATURES_HEADING}   xpath=//h2[contains(@class,"title") and normalize-space(.)="Features Items"]

*** Keywords ***
Home Page Should Be Displayed
    Wait Until Page Contains Element    ${HOME_NAV_PRODUCTS}
    Wait Until Page Contains Element    ${HOME_FEATURES_HEADING}

Open Login Page
    Click Element    ${HOME_NAV_LOGIN}
    Wait Until Location Contains    /login

Open Products Page
    Click Element    ${HOME_NAV_PRODUCTS}
    Wait Until Location Contains    /products
