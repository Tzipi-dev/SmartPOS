
# SmartPOS COBOL

Business Logic Engine for SmartPOS.

## Requirements

- Windows 10/11
- GnuCOBOL 3.2+
- VS Code

## Installation

Verify GnuCOBOL:

cobc --version

## Build

Run:

build.bat

## Run

Run:

run-example.bat

## Tests

Run:

tests\run-tests.bat

## Modules

- Sales
- Inventory
- Profitability
- Calculations

## Architecture

Angular -> Java -> COBOL

Java manages MongoDB.
COBOL manages business calculations.

## Future Development

- Returns calculations
- Cancellation calculations
- Purchase order calculations
- Advanced inventory rules
- Financial reports
- Java integration
