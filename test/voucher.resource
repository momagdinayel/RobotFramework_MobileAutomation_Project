*** Settings ***
Resource    ../config/base.robot
Library     AppiumLibrary

*** Keywords ***

Navigate to Voucher Section
    Wait Until Page Contains Element    ${voucher_button}       timeout=20s
    Click Element       ${voucher_button}

Enter Promo Code and Add
    [Arguments]      ${promoCode}
    Wait Until Page Contains Element    ${promo_code_field}      timeout=20s
    Input Text          ${promo_code_field}     ${promoCode}
    Click Element       ${add_promo_button}

Click profile Icon
    Wait Until Page Contains Element    ${profile_icon}    timeout=20s
    Click Element    ${profile_icon}

Verify Error Message
    Wait Until Page Contains Element    ${error_message}    timeout=20s

Click Back Button Voucher Screen
    Wait Until Page Contains Element    ${BackButtonVoucherScreen}      timeout=20s
    Click Element    ${BackButtonVoucherScreen}

Verify Navigating to Profile Screen
    Wait Until Page Contains Element    ${Personal_Information}     timeout=20s
    Wait Until Page Contains Element    ${Profile_Initial_Name}     timeout=20s
    Wait Until Page Contains Element    ${Profile_Text_Phone}     timeout=20s
