
# SmartPOS - Java COBOL Integration

## Architecture

Angular:
User Interface

Java Spring Boot:
API, Authentication, MongoDB,
Validation and orchestration.

COBOL:
Business calculations and rules.

MongoDB:
Data storage.

## Communication

Java starts the COBOL executable
using ProcessBuilder.

Java sends numerical arguments.

COBOL returns calculation results.

Java validates the results and
continues the business process.

## Example

SALE 2 1200 10 0 500

## Important Rules

1. COBOL does not access MongoDB.
2. COBOL does not manage users.
3. Java validates incoming data.
4. Java handles database transactions.
5. COBOL performs business calculations.
6. Java checks the COBOL exit code.
7. Java must handle execution errors.
