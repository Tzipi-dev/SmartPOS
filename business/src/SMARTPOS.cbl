
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SMARTPOS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 WS-OP-SALE             PIC X(30) VALUE "SALE".
       01 WS-OP-INVENTORY        PIC X(30) VALUE "INVENTORY".
       01 WS-OP-PROFITABILITY    PIC X(30) VALUE "PROFITABILITY".
       01 WS-OP-CALCULATIONS     PIC X(30) VALUE "CALCULATIONS".

       01 WS-OPERATION           PIC X(30).
       01 WS-ARG-1-TEXT          PIC X(40).
       01 WS-ARG-2-TEXT          PIC X(40).
       01 WS-ARG-3-TEXT          PIC X(40).
       01 WS-ARG-4-TEXT          PIC X(40).
       01 WS-ARG-5-TEXT          PIC X(40).

       01 WS-ARG-1               PIC S9(9)V99 COMP-3.
       01 WS-ARG-2               PIC S9(9)V99 COMP-3.
       01 WS-ARG-3               PIC S9(5)V99 COMP-3.
       01 WS-ARG-4               PIC S9(5)V99 COMP-3.
       01 WS-ARG-5               PIC S9(9)V99 COMP-3.

       01 WS-QTY                 PIC S9(9)V99 COMP-3.
       01 WS-UNIT-PRICE          PIC S9(9)V99 COMP-3.
       01 WS-DISCOUNT-PCT        PIC S9(5)V99 COMP-3.
       01 WS-TAX-PCT             PIC S9(5)V99 COMP-3.
       01 WS-UNIT-COST           PIC S9(9)V99 COMP-3.

       01 WS-CURRENT-STOCK       PIC S9(9)V99 COMP-3.
       01 WS-STOCK-CHANGE        PIC S9(9)V99 COMP-3.

       01 WS-REVENUE             PIC S9(11)V99 COMP-3.
       01 WS-COST                PIC S9(11)V99 COMP-3.
       01 WS-DISCOUNT-AMOUNT     PIC S9(11)V99 COMP-3.
       01 WS-TAX-AMOUNT          PIC S9(11)V99 COMP-3.
       01 WS-SUBTOTAL            PIC S9(11)V99 COMP-3.
       01 WS-TOTAL               PIC S9(11)V99 COMP-3.
       01 WS-PROFIT              PIC S9(11)V99 COMP-3.
       01 WS-MARGIN              PIC S9(5)V99 COMP-3.
       01 WS-NEW-STOCK           PIC S9(11)V99 COMP-3.

       01 WS-OUT-1               PIC -(11)9.99.
       01 WS-OUT-2               PIC -(11)9.99.
       01 WS-OUT-3               PIC -(11)9.99.
       01 WS-OUT-4               PIC -(11)9.99.
       01 WS-OUT-5               PIC -(11)9.99.
       01 WS-OUT-6               PIC -(11)9.99.
       01 WS-OUT-7               PIC -(11)9.99.
       01 WS-OUT-8               PIC -(11)9.99.
       01 WS-OUT-PCT             PIC -(5)9.99.

       01 WS-STATUS              PIC X(10).
       01 WS-MESSAGE             PIC X(80).

       PROCEDURE DIVISION.

       MAIN.
           INITIALIZE WS-ARG-1
                      WS-ARG-2
                      WS-ARG-3
                      WS-ARG-4
                      WS-ARG-5
                      WS-SUBTOTAL
                      WS-DISCOUNT-AMOUNT
                      WS-REVENUE
                      WS-TAX-AMOUNT
                      WS-TOTAL
                      WS-COST
                      WS-PROFIT
                      WS-MARGIN
                      WS-NEW-STOCK

           ACCEPT WS-OPERATION FROM ARGUMENT-VALUE
           ACCEPT WS-ARG-1-TEXT FROM ARGUMENT-VALUE
           ACCEPT WS-ARG-2-TEXT FROM ARGUMENT-VALUE
           ACCEPT WS-ARG-3-TEXT FROM ARGUMENT-VALUE
           ACCEPT WS-ARG-4-TEXT FROM ARGUMENT-VALUE
           ACCEPT WS-ARG-5-TEXT FROM ARGUMENT-VALUE

           MOVE "OK" TO WS-STATUS
           MOVE "SUCCESS" TO WS-MESSAGE

           IF FUNCTION TRIM(WS-ARG-1-TEXT) NOT = SPACES
               COMPUTE WS-ARG-1 =
                   FUNCTION NUMVAL(WS-ARG-1-TEXT)
           END-IF

           IF FUNCTION TRIM(WS-ARG-2-TEXT) NOT = SPACES
               COMPUTE WS-ARG-2 =
                   FUNCTION NUMVAL(WS-ARG-2-TEXT)
           END-IF

           IF FUNCTION TRIM(WS-ARG-3-TEXT) NOT = SPACES
               COMPUTE WS-ARG-3 =
                   FUNCTION NUMVAL(WS-ARG-3-TEXT)
           END-IF

           IF FUNCTION TRIM(WS-ARG-4-TEXT) NOT = SPACES
               COMPUTE WS-ARG-4 =
                   FUNCTION NUMVAL(WS-ARG-4-TEXT)
           END-IF

           IF FUNCTION TRIM(WS-ARG-5-TEXT) NOT = SPACES
               COMPUTE WS-ARG-5 =
                   FUNCTION NUMVAL(WS-ARG-5-TEXT)
           END-IF

           EVALUATE FUNCTION TRIM(WS-OPERATION)
               WHEN WS-OP-SALE
                   PERFORM PROCESS-SALE
               WHEN WS-OP-INVENTORY
                   PERFORM PROCESS-INVENTORY
               WHEN WS-OP-PROFITABILITY
                   PERFORM PROCESS-PROFITABILITY
               WHEN WS-OP-CALCULATIONS
                   PERFORM PROCESS-CALCULATIONS
               WHEN OTHER
                   MOVE "ERROR" TO WS-STATUS
                   MOVE "UNKNOWN_OPERATION" TO WS-MESSAGE
           END-EVALUATE

           PERFORM DISPLAY-RESULT

           IF WS-STATUS = "ERROR"
               MOVE 1 TO RETURN-CODE
           ELSE
               MOVE 0 TO RETURN-CODE
           END-IF

           STOP RUN.

       PROCESS-SALE.

           MOVE WS-ARG-1 TO WS-QTY
           MOVE WS-ARG-2 TO WS-UNIT-PRICE
           MOVE WS-ARG-3 TO WS-DISCOUNT-PCT
           MOVE WS-ARG-4 TO WS-TAX-PCT
           MOVE WS-ARG-5 TO WS-UNIT-COST

           IF WS-QTY <= 0 OR WS-UNIT-PRICE < 0
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_QUANTITY_OR_PRICE"
                   TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           IF WS-DISCOUNT-PCT < 0 OR
              WS-DISCOUNT-PCT > 100
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_DISCOUNT_PERCENT"
                   TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           IF WS-TAX-PCT < 0 OR WS-TAX-PCT > 100
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_TAX_PERCENT" TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           IF WS-UNIT-COST < 0
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_UNIT_COST" TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           COMPUTE WS-SUBTOTAL ROUNDED =
               WS-QTY * WS-UNIT-PRICE

           COMPUTE WS-DISCOUNT-AMOUNT ROUNDED =
               WS-SUBTOTAL * WS-DISCOUNT-PCT / 100

           COMPUTE WS-REVENUE =
               WS-SUBTOTAL - WS-DISCOUNT-AMOUNT

           COMPUTE WS-TAX-AMOUNT ROUNDED =
               WS-REVENUE * WS-TAX-PCT / 100

           COMPUTE WS-TOTAL =
               WS-REVENUE + WS-TAX-AMOUNT

           COMPUTE WS-COST ROUNDED =
               WS-QTY * WS-UNIT-COST

           COMPUTE WS-PROFIT =
               WS-REVENUE - WS-COST

           MOVE 0 TO WS-MARGIN

           IF WS-REVENUE NOT = 0
               COMPUTE WS-MARGIN ROUNDED =
                   WS-PROFIT * 100 / WS-REVENUE
           END-IF.

       PROCESS-INVENTORY.

           MOVE WS-ARG-1 TO WS-CURRENT-STOCK
           MOVE WS-ARG-2 TO WS-STOCK-CHANGE

           IF WS-CURRENT-STOCK < 0
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_CURRENT_STOCK"
                   TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           COMPUTE WS-NEW-STOCK =
               WS-CURRENT-STOCK + WS-STOCK-CHANGE

           IF WS-NEW-STOCK < 0
               MOVE "ERROR" TO WS-STATUS
               MOVE "INSUFFICIENT_STOCK" TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF.

       PROCESS-PROFITABILITY.

           MOVE WS-ARG-1 TO WS-REVENUE
           MOVE WS-ARG-2 TO WS-COST

           IF WS-REVENUE < 0 OR WS-COST < 0
               MOVE "ERROR" TO WS-STATUS
               MOVE "NEGATIVE_REVENUE_OR_COST"
                   TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           COMPUTE WS-PROFIT =
               WS-REVENUE - WS-COST

           MOVE 0 TO WS-MARGIN

           IF WS-REVENUE NOT = 0
               COMPUTE WS-MARGIN ROUNDED =
                   WS-PROFIT * 100 / WS-REVENUE
           END-IF.

       PROCESS-CALCULATIONS.

           MOVE WS-ARG-1 TO WS-SUBTOTAL
           MOVE WS-ARG-2 TO WS-DISCOUNT-PCT
           MOVE WS-ARG-3 TO WS-TAX-PCT

           IF WS-SUBTOTAL < 0
               MOVE "ERROR" TO WS-STATUS
               MOVE "NEGATIVE_SUBTOTAL" TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           IF WS-DISCOUNT-PCT < 0 OR
              WS-DISCOUNT-PCT > 100
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_DISCOUNT_PERCENT"
                   TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           IF WS-TAX-PCT < 0 OR WS-TAX-PCT > 100
               MOVE "ERROR" TO WS-STATUS
               MOVE "INVALID_TAX_PERCENT" TO WS-MESSAGE
               EXIT PARAGRAPH
           END-IF

           COMPUTE WS-DISCOUNT-AMOUNT ROUNDED =
               WS-SUBTOTAL * WS-DISCOUNT-PCT / 100

           COMPUTE WS-REVENUE =
               WS-SUBTOTAL - WS-DISCOUNT-AMOUNT

           COMPUTE WS-TAX-AMOUNT ROUNDED =
               WS-REVENUE * WS-TAX-PCT / 100

           COMPUTE WS-TOTAL =
               WS-REVENUE + WS-TAX-AMOUNT.

       DISPLAY-RESULT.

           MOVE WS-ARG-1 TO WS-OUT-1
           MOVE WS-ARG-2 TO WS-OUT-2
           MOVE WS-SUBTOTAL TO WS-OUT-3
           MOVE WS-DISCOUNT-AMOUNT TO WS-OUT-4
           MOVE WS-REVENUE TO WS-OUT-5
           MOVE WS-TAX-AMOUNT TO WS-OUT-6
           MOVE WS-TOTAL TO WS-OUT-7
           MOVE WS-PROFIT TO WS-OUT-8
           MOVE WS-MARGIN TO WS-OUT-PCT

           DISPLAY "STATUS=" FUNCTION TRIM(WS-STATUS)
           DISPLAY "MESSAGE=" FUNCTION TRIM(WS-MESSAGE)

           EVALUATE FUNCTION TRIM(WS-OPERATION)

               WHEN WS-OP-SALE
                   DISPLAY "QUANTITY="
                       FUNCTION TRIM(WS-OUT-1)
                   DISPLAY "UNIT_PRICE="
                       FUNCTION TRIM(WS-OUT-2)
                   DISPLAY "SUBTOTAL="
                       FUNCTION TRIM(WS-OUT-3)
                   DISPLAY "DISCOUNT="
                       FUNCTION TRIM(WS-OUT-4)
                   DISPLAY "NET_REVENUE="
                       FUNCTION TRIM(WS-OUT-5)
                   DISPLAY "TAX="
                       FUNCTION TRIM(WS-OUT-6)
                   DISPLAY "TOTAL="
                       FUNCTION TRIM(WS-OUT-7)
                   DISPLAY "PROFIT="
                       FUNCTION TRIM(WS-OUT-8)
                   DISPLAY "MARGIN_PERCENT="
                       FUNCTION TRIM(WS-OUT-PCT)

               WHEN WS-OP-INVENTORY
                   MOVE WS-NEW-STOCK TO WS-OUT-3
                   DISPLAY "CURRENT_STOCK="
                       FUNCTION TRIM(WS-OUT-1)
                   DISPLAY "CHANGE="
                       FUNCTION TRIM(WS-OUT-2)
                   DISPLAY "NEW_STOCK="
                       FUNCTION TRIM(WS-OUT-3)

               WHEN WS-OP-PROFITABILITY
                   DISPLAY "REVENUE="
                       FUNCTION TRIM(WS-OUT-1)
                   DISPLAY "COST="
                       FUNCTION TRIM(WS-OUT-2)
                   DISPLAY "PROFIT="
                       FUNCTION TRIM(WS-OUT-8)
                   DISPLAY "MARGIN_PERCENT="
                       FUNCTION TRIM(WS-OUT-PCT)

               WHEN WS-OP-CALCULATIONS
                   DISPLAY "SUBTOTAL="
                       FUNCTION TRIM(WS-OUT-3)
                   DISPLAY "DISCOUNT="
                       FUNCTION TRIM(WS-OUT-4)
                   DISPLAY "NET_REVENUE="
                       FUNCTION TRIM(WS-OUT-5)
                   DISPLAY "TAX="
                       FUNCTION TRIM(WS-OUT-6)
                   DISPLAY "TOTAL="
                       FUNCTION TRIM(WS-OUT-7)

           END-EVALUATE.
           
      *    jjjjj