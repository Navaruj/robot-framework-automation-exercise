*** Settings ***
Documentation       Product discovery tests.
Resource            ../../resources/common.resource
Resource            ../../resources/pages/home_page.resource
Resource            ../../resources/pages/products_page.resource
Test Setup          Open Test Browser
Test Teardown       Close Test Browser

*** Test Cases ***
User Can Search For An Existing Product
    [Documentation]    Verify that an existing product is returned by search.
    [Tags]    smoke    regression    products
    Home Page Should Be Displayed
    Open Products Page
    Search For Product    Blue Top
    Search Results Should Contain Product    Blue Top
