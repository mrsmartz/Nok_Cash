*** Variables ***
${system}    NOK_CASH
${stamp_date}
${stamp_time}

*** Keywords ***
# Create PIC format : DDMMYYY_TIMEHHMM_SYSTEM_TCNUMBER_NAMESCREEN.png
CAPTURE SCREEN DATE AND TIME
    ${stamp_date}    Get Current Date    result_format=%Y-%m-%m
    ${stamp_time}    Get Current Date    result_format=%H.%M.%S
    Set Global Variable    ${stamp_date}
    Set Global Variable    ${stamp_time}


CAPTURE SCREEN CURRENT PAGE
    [Arguments]    ${file_name}
    CAPTURE SCREEN DATE AND TIME
    Capture Page Screenshot    ${OUTPUT DIR}${/}PIC${/}${stamp_date}${/}${stamp_date}_${stamp_time} - ${system} - ${file_name}.png