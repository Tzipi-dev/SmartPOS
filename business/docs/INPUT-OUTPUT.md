
# SmartPOS COBOL - Input and Output

## SALE

Arguments:
1. Quantity
2. Unit Price
3. Discount Percentage
4. Tax Percentage
5. Unit Cost

Example:
SMARTPOS.exe SALE 2 1200 10 0 500

Calculations:
- Subtotal = Quantity * Unit Price
- Discount = Subtotal * Discount Percentage / 100
- Revenue = Subtotal - Discount
- Tax = Revenue * Tax Percentage / 100
- Total = Revenue + Tax
- Cost = Quantity * Unit Cost
- Profit = Revenue - Cost

## INVENTORY

Arguments:
1. Current Stock
2. Stock Change

Positive value = Add stock.
Negative value = Remove stock.

Example:
SMARTPOS.exe INVENTORY 5 -2

The operation fails if stock becomes negative.

## PROFITABILITY

Arguments:
1. Revenue
2. Cost

Example:
SMARTPOS.exe PROFITABILITY 1200 500

Calculations:
- Profit = Revenue - Cost
- Margin = Profit / Revenue * 100

## CALCULATIONS

Arguments:
1. Subtotal
2. Discount Percentage
3. Tax Percentage

Example:
SMARTPOS.exe CALCULATIONS 1000 10 0

## OUTPUT

The program returns:

STATUS=OK
MESSAGE=SUCCESS

Or:

STATUS=ERROR
MESSAGE=ERROR_DESCRIPTION
