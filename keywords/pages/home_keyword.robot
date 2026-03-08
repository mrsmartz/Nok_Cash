*** Keywords ***
CLICK BUTTON COOKIE ACCEPT ALL
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}


CLICK ICON NOK CASH
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}