*** Settings ***
Documentation       Negative authentication tests using a data-driven template.
Resource            ../../resources/common.resource
Resource            ../../resources/pages/home_page.resource
Resource            ../../resources/pages/login_page.resource
Test Setup          Open Test Browser
Test Teardown       Close Test Browser
Test Template       Login Should Fail With Invalid Credentials
Test Tags           regression    authentication

*** Test Cases ***                  EMAIL                         PASSWORD
Unregistered Email                  portfolio-user@example.com    InvalidPassword123!
Invalid Email And Password          invalid@example.com           wrong-password

*** Keywords ***
Login Should Fail With Invalid Credentials
    [Arguments]    ${email}    ${password}
    Open Login Page
    Login With Credentials    ${email}    ${password}
    Login Error Should Be Displayed    Your email or password is incorrect!
