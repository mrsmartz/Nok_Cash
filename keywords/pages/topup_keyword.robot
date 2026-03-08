*** Keywords ***
CLICK BUTTON QUICK SELECT
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}


INPUT AMOUNT ADD
    [Arguments]    ${locator}    ${data}    ${timeout}=15s
    INPUT TEXT AND WAIT ELEMENT    ${locator}    ${data}    ${timeout}


CLICK BUTTON PAYMENT
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}


CLICK BUTTON CANCEL
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}