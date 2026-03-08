*** Keywords ***
CLICK BUTTON COPY
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}


CLICK BUTTON CANCEL ORDER
    [Arguments]    ${locator}    ${timeout}=15s
    CLICK AND WAIT ELEMENT    ${locator}    ${timeout}