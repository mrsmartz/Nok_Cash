*** Keywords ***
OPEN BROWSER AND MAXIMIZE 
    [Arguments]     ${URL}    ${BROWSER}
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window