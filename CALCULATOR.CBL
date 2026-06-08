       IDENTIFICATION DIVISION.
       PROGRAM-ID. AGECAL.
       AUTHOR. PAVAN KUMAR.
       DATE-WRITTEN. 10/06/2024.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
         01 WS-NUMBER1 PIC 9(4) VALUE ZEROS.
         01 WS-NUMBER2 PIC 9(4) VALUE ZEROS.
         01 WS-RESULT  PIC 9(4) VALUE ZEROS.
         01 WS-CHOICE  PIC 9(1) VALUE ZEROS.
       PROCEDURE DIVISION.
           DISPLAY '-------------------------------------'.
            DISPLAY "WELCOME TO THE SIMPLE CALCULATOR!".
            DISPLAY '-------------------------------------'.
            ACCEPT WS-NUMBER1 .
            DISPLAY "THE FIRST NUMBER: " WS-NUMBER1 .
            DISPLAY '-------------------------------------'.
           ACCEPT WS-NUMBER2.
           DISPLAY "THE SECOND NUMBER: " WS-NUMBER2.
           DISPLAY '-------------------------------------'.
            DISPLAY '*************************************'
            DISPLAY "1. ADDITION".
               DISPLAY "2. SUBTRACTION".
                 DISPLAY "3. MULTIPLICATION".
                   DISPLAY "4. DIVISION".
             DISPLAY '-------------------------------------'.
             ACCEPT WS-CHOICE.
             DISPLAY '-------------------------------------'.
             DISPLAY "YOU CHOSE OPTION: " WS-CHOICE.
             DISPLAY '-------------------------------------'.
             EVALUATE WS-CHOICE
                 WHEN 1
                    DISPLAY "ADDING " WS-NUMBER1 " AND " WS-NUMBER2
                    COMPUTE WS-RESULT = WS-NUMBER1 + WS-NUMBER2
                    DISPLAY "RESULT: " WS-RESULT
                 WHEN 2
                  DISPLAY "SUBTRACTING " WS-NUMBER2 " FROM " WS-NUMBER1
                  COMPUTE WS-RESULT = WS-NUMBER1 - WS-NUMBER2
                  DISPLAY "RESULT: " WS-RESULT
                 WHEN 3
                   DISPLAY "MULTIPLYING " WS-NUMBER1 " AND " WS-NUMBER2
                   COMPUTE WS-RESULT = WS-NUMBER1 * WS-NUMBER2
                   DISPLAY "RESULT: " WS-RESULT
                 WHEN 4
                    DISPLAY "DIVIDING " WS-NUMBER1 " BY " WS-NUMBER2
                    IF WS-NUMBER2 NOT = ZERO
                       COMPUTE WS-RESULT = WS-NUMBER1 / WS-NUMBER2
                       DISPLAY "RESULT: " WS-RESULT
                    ELSE
                       DISPLAY "ERROR: DIVISION BY ZERO"
                    END-IF
                 WHEN OTHER
                    DISPLAY "INVALID CHOICE"
             END-EVALUATE.
             DISPLAY '-------------------------------------'.
              DISPLAY "THANK YOU FOR USING THE CALCULATOR!"
              DISPLAY '-------------------------------------'.
           STOP RUN.
