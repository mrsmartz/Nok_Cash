*** Settings ***
Resource    ${CURDIR}${/}..${/}..${/}resources${/}import.resource
Suite Setup       OPEN BROWSER AND MAXIMIZE     ${URL}    ${BROWSER}
Suite Teardown    Close Browser


*** Test Cases ***
### TOPUP ###
TS-TOPUP-01
    [Documentation]    Verify NokCash Banner is displayed on Homepage
    [Tags]    totup    TS-TOPUP-01
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    SCROLL AND WAIT ELEMENT            ${nok_cash_icon_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-01


TS-TOPUP-02
    [Documentation]    Verify user can click NokCash Banner
    [Tags]    totup    TS-TOPUP-02
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain           nok-cash
    CAPTURE SCREEN CURRENT PAGE       file_name=TS-TOPUP-02


TS-TOPUP-03
    [Documentation]    Verify Quick Select amount with one selection
    [Tags]    totup    TS-TOPUP-03
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_105_bath_locator}
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-03


TS-TOPUP-04
    [Documentation]    Verify Quick Select amount with two selections
    [Tags]    totup    TS-TOPUP-04
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_105_bath_locator}
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_210_bath_locator}
    Element Text Should Be             ${lbl_total_value_locator}    315.00
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-04


TS-TOPUP-05
    [Documentation]    Verify cumulative amount when clicking the same Quick Select multiple times
    [Tags]    totup    TS-TOPUP-05
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_105_bath_locator}
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_105_bath_locator}
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_105_bath_locator}
    Element Text Should Be             ${lbl_total_value_locator}    315.00
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-05


TS-TOPUP-06
    [Documentation]    Verify Quick Select combined with manual input
    [Tags]    totup    TS-TOPUP-06
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    CLICK BUTTON QUICK SELECT          ${btn_quick_select_105_bath_locator}
    INPUT AMOUNT ADD                   ${input_amount_add}    500
    Element Text Should Be             ${lbl_total_value_locator}    615.00
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-06


TS-TOPUP-07
    [Documentation]    Verify clicking Pay button when no amount is entered
    [Tags]    totup    TS-TOPUP-07
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    Element Should Be Disabled         ${btn_payment_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-07


TS-TOPUP-08
    [Documentation]    Verify entering amount as zero
    [Tags]    totup    TS-TOPUP-08
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                  ${input_amount_add}    0
    Element Should Be Disabled         ${btn_payment_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-08


TS-TOPUP-09
    [Documentation]    Verify entering amount below minimum top-up limit
    [Tags]    totup    TS-TOPUP-09
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           104
    Element Text Should Be             ${lbl_total_value_locator}    104.00
    Element Should Be Disabled         ${btn_payment_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-09


TS-TOPUP-10
    [Documentation]    Verify top-up amount below maximum limit
    [Tags]    totup    TS-TOPUP-10
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           1999999
    Element Text Should Be             ${lbl_total_value_locator}    1999999.00
    Element Should Be Enabled          ${btn_payment_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-10


TS-TOPUP-11
    [Documentation]    Verify top-up amount equal to maximum limit
    [Tags]    totup    TS-TOPUP-11
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           2000000
    Element Text Should Be             ${lbl_total_value_locator}    2000000.00
    Element Should Be Enabled          ${btn_payment_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-11


TS-TOPUP-12
    [Documentation]    Verify top-up amount above maximum limit
    [Tags]    totup    TS-TOPUP-12
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           2000001
    Element Text Should Be             ${lbl_total_value_locator}    2000000.00
    Element Should Be Enabled          ${btn_payment_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-12


TS-TOPUP-13
    [Documentation]    Verify top-up amount above maximum limit
    [Tags]    totup    TS-TOPUP-13
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}    หนึ่งร้อย
    INPUT AMOUNT ADD                   ${input_amount_add}    Hundred
    INPUT AMOUNT ADD                   ${input_amount_add}    -@.#$
    ${text}    Get Text                ${input_amount_add}
    Should Be Empty    ${text}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-13


TS-TOPUP-14
    [Documentation]    Verify top-up amount equal to minimum limit
    [Tags]    totup    TS-TOPUP-14
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-14


TS-TOPUP-15
    [Documentation]    Verify top-up amount equal to minimum limit
    [Tags]    totup    TS-TOPUP-15
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           106
    Element Text Should Be             ${lbl_total_value_locator}    106.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-15


TS-TOPUP-16
    [Documentation]    Verify top-up amount equal to minimum limit
    [Tags]    totup    TS-TOPUP-16
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    CLICK BUTTON CANCEL                ${btn_cancel_locator}
    Location Should Be                 ${URL}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-TOPUP-16


### PAYMENT ###
TS-PAY-01
    [Documentation]    Verify Order Summary is displayed correctly
    [Tags]    payment    TS-PAY-01
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    CLICK BUTTON DETAIL                ${btn_detail_locator}
    Element Text Should Be             ${btn_detail_order_cash_locator}              105
    Element Text Should Be             ${btn_detail_order_sub_price_locator}         105
    Element Text Should Be             ${btn_detail_order_total_price_locator}       105
    Element Text Should Be             ${btn_detail_order_payment_amount_locator}    105
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-01


TS-PAY-02
    [Documentation]    Verify bank account name and number display
    [Tags]    payment    TS-PAY-02
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    Page Should Contain                ${BANK_ACCOUNT}
    Page Should Contain                ${BANK_ACCOUNT_NO}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-02


TS-PAY-03
    [Documentation]    Verify Copy Bank Account button
    [Tags]    payment    TS-PAY-03
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    CLICK BUTTON COPY                  ${btn_copy_bank_account_no_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-03


TS-PAY-04
    [Documentation]    Verify valid slip upload
    [Tags]    payment    TS-PAY-04
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    Choose File                        ${btn_choose_file_locator}     ${CURDIR}${/}..${/}files_upload${/}slip_success.jpg
    Page Should Contain Element        ${btn_slip_preview_locator}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-04


TS-PAY-05
    [Documentation]    Verify invalid slip file type upload
    [Tags]    payment    TS-PAY-05
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    Choose File                        ${btn_choose_file_locator}     ${CURDIR}${/}..${/}files_upload${/}document.pdf
    Page Should Contain                Invalid file type
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-05


TS-PAY-07
    [Documentation]    Verify session timeout
    [Tags]    payment    TS-PAY-06
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    Sleep                              15m
    Element Text Should Be             ${lbl_session_timeout_locator}    ${LBL_SESSION_TIMEOUT}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-07


TS-PAY-08
    [Documentation]     Verify cancel order functionality
    [Tags]    payment    TS-PAY-06
    CLICK BUTTON COOKIE ACCEPT ALL     ${cookie_accept_all_locator}
    CLICK ICON NOK CASH                ${nok_cash_icon_locator}
    Location Should Contain            nok-cash
    INPUT AMOUNT ADD                   ${input_amount_add}           105
    Element Text Should Be             ${lbl_total_value_locator}    105.00
    Element Should Be Enabled          ${btn_payment_locator}
    CLICK BUTTON PAYMENT               ${btn_payment_locator}
    Location Should Contain            payment
    CLICK BUTTON CANCEL ORDER          ${btn_cancel_order_locator}
    Location Should Be                 ${URL}
    CAPTURE SCREEN CURRENT PAGE        file_name=TS-PAY-08