*** Settings ***
Documentation    Keywords and locators for authentication scenarios.
Library          SeleniumLibrary

*** Variables ***
${LOGIN_EMAIL}       css=input[data-qa="login-email"]
${LOGIN_PASSWORD}    css=input[data-qa="login-password"]
${LOGIN_BUTTON}      css=button[data-qa="login-button"]
${LOGIN_ERROR}       xpath=//form[@action="/login"]//p

*** Keywords ***
Login With Credentials
    [Arguments]    ${email}    ${password}
    Wait Until Element Is Visible    ${LOGIN_EMAIL}
    Input Text        ${LOGIN_EMAIL}       ${email}
    Input Password    ${LOGIN_PASSWORD}    ${password}
    Click Button      ${LOGIN_BUTTON}

Login Error Should Be Displayed
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    ${LOGIN_ERROR}
    Element Text Should Be    ${LOGIN_ERROR}    ${expected_message}
