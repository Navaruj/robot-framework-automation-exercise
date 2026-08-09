*** Settings ***
Documentation       Shopping cart tests.
Resource            ../../resources/common.resource
Resource            ../../resources/pages/home_page.resource
Resource            ../../resources/pages/products_page.resource
Resource            ../../resources/pages/cart_page.resource
Test Setup          Open Test Browser
Test Teardown       Close Test Browser

*** Test Cases ***
Guest Can Add A Product To Cart
    [Documentation]    Add a product from the product list and verify it in the cart.
    [Tags]    smoke    regression    cart
    Open Products Page
    Add Product To Cart By Id    1
    Open Cart From Confirmation Modal
    Cart Should Contain Product    1    Blue Top
