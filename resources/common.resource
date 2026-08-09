*** Settings ***
Documentation    Shared browser setup and teardown keywords.
Library          SeleniumLibrary
Library          OperatingSystem
Resource         ../variables/dev.robot

*** Variables ***
${WINDOW_SIZE_ARGUMENT}      --window-size=1440,1000
${DISABLE_NOTIFICATIONS}     --disable-notifications
${HEADLESS_ARGUMENT}         --headless=new
${NO_SANDBOX_ARGUMENT}       --no-sandbox
${DISABLE_DEV_SHM_ARGUMENT}  --disable-dev-shm-usage

*** Keywords ***
Open Test Browser
    Set Selenium Timeout    ${DEFAULT_TIMEOUT}
    Set Environment Variable    SE_SKIP_DRIVER_IN_PATH    true
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    ${WINDOW_SIZE_ARGUMENT}
    Call Method    ${options}    add_argument    ${DISABLE_NOTIFICATIONS}
    IF    '${HEADLESS}'.lower() == 'true'
        Call Method    ${options}    add_argument    ${HEADLESS_ARGUMENT}
        Call Method    ${options}    add_argument    ${NO_SANDBOX_ARGUMENT}
        Call Method    ${options}    add_argument    ${DISABLE_DEV_SHM_ARGUMENT}
    END
    Open Browser    ${BASE_URL}    ${BROWSER}    options=${options}
    Set Selenium Speed    ${SELENIUM_SPEED}
    Wait Until Page Contains Element    css=a[href="/products"]

Close Test Browser
    Close All Browsers
