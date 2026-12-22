*** Settings ***
Resource    ../config/base.robot
Resource    voucher.resource
Library     AppiumLibrary

*** Test Cases ***
Open Application
    Open Application    http://127.0.0.1:4723    platformName=android    appium:deviceName=emulator-5562    appium:automationName=UiAutomator2
    


Open Application Valid Voucher Interact
    [Documentation]    Test the Valid Voucher interactivity
    [Tags]             smoke
    Open The Application  ${remote_url}    ${DEVICE_NAME}          ${platformName}     ${app_package}      ${app_activity}
    Login to App
    Wait Until Page Contains Element    ${profile_icon}     timeout=20s
    Navigate to Voucher Section
    Enter Promo Code and Add    ${promoCode}
    Verify Error Message

Open Application Invalid Voucher Interact
    [Documentation]    Test the Invalid Voucher interactivity
    [Tags]             smoke
    Open The Application  ${remote_url}    ${DEVICE_NAME}          ${platformName}     ${app_package}      ${app_activity}
    Login to App
    Click profile Icon
    Navigate to Voucher Section
    Enter Promo Code and Add    ${promoCode}
    Verify Error Message

Verify Back Button in Voucher Screen
    [Documentation]    Test the Back Button in Voucher Screen functionality
    [Tags]             smoke
    Open The Application  ${remote_url}    ${DEVICE_NAME}          ${platformName}     ${app_package}      ${app_activity}
    Login to App
    Click profile Icon
    Navigate to Voucher Section
    Click Back Button Voucher Screen
    Verify Navigating to Profile Screen

