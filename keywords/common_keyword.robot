*** Keywords ***
CLICK AND WAIT ELEMENT
    [Arguments]    ${locator}    ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Click Element    ${locator}


INPUT TEXT AND WAIT ELEMENT
    [Arguments]    ${locator}    ${data}    ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Input Text    ${locator}    ${data}


SCROLL AND WAIT ELEMENT
    [Arguments]    ${locator}
    Wait Until Element Is Visible     ${locator}
    Scroll Element Into View          ${locator}