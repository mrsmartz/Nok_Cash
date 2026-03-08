*** Settings ***
Library        SeleniumLibrary
Library        DateTime

# Keywords
Resource       ${CURDIR}${/}..${/}keywords${/}capture_screen_keyword.robot
Resource       ${CURDIR}${/}..${/}keywords${/}common_keyword.robot
Resource       ${CURDIR}${/}..${/}keywords${/}pages${/}home_keyword.robot
Resource       ${CURDIR}${/}..${/}keywords${/}pages${/}login_keyword.robot
Resource       ${CURDIR}${/}..${/}keywords${/}pages${/}payment_keyword.robot
Resource       ${CURDIR}${/}..${/}keywords${/}pages${/}topup_keyword.robot

# locator
Resource       ${CURDIR}${/}..${/}locators${/}pages${/}home_locator.robot
Resource       ${CURDIR}${/}..${/}locators${/}pages${/}payment_locator.robot
Resource       ${CURDIR}${/}..${/}locators${/}pages${/}topup_locator.robot

# variable
Resource      ${CURDIR}${/}..${/}variable${/}variable.robot