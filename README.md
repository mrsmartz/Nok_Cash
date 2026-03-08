# NOK CASH Automation Test
Automation test project for **NokCash Top-up feature** on https://ลอตเตอรี่พลัส.com/
Developed using **Robot Framework** with **Selenium**.

## Overview
This project automates the validation of the NokCash workflow including:
- NokCash banner on homepage
- Navigation to top-up page
- Quick Select amount behavior
- Amount validation (min / max / invalid input)
- Payment process
- Slip upload validation
- Session timeout and cancel order

## Project Structure
```
NOK_CASH
├── README.md
├── files_upload
│   ├── document.pdf
│   └── slip_success.jpg
├── keywords
│   ├── capture_screen_keyword.robot
│   ├── common_keyword.robot
│   └── pages
│       ├── home_keyword.robot
│       ├── login_keyword.robot
│       ├── payment_keyword.robot
│       └── topup_keyword.robot
├── locators
│   └── pages
│       ├── home_locator.robot
│       ├── payment_locator.robot
│       └── topup_locator.robot
├── resources
│   └── import.resource
├── testscripts
│   └── web
│       └── TS_Nok_Cash.robot
├── variable
│   └── variable.robot
└── results
```
## Prerequisites
Ensure you have the following installed on your system:
- Python 3.x
- pip3 install robotframework
- pip3 install robotframework-seleniumlibrary
- pip3 install pyyaml
- Google Chrome browser and ChromeDriver

## Test Execution
- robot .\testscript\web\TS_Nok_Cash.robot