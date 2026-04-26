Non-restoring algorithm

DATA SEGMENT
    dividend DB 25       ; Example Dividend
    divisor  DB 6        ; Example Divisor
    quotient DB ?        ; Result Quotient
    remainder DB ?       ; Result Remainder
DATA ENDS

CODE SEGMENT
ASSUME CS:CODE, DS:DATA

MAIN PROC
    ; Initialize Data Segment
    MOV AX, DATA
    MOV DS, AX

    ; Load values
    MOV AL, dividend     ; Q (Quotient register)
    MOV BL, divisor      ; M (Divisor)
    XOR AH, AH           ; A = 0 (Remainder register)

    MOV CL, 8            ; Number of bits = 8

NEXT_STEP:
    ; Step 1: Shift left (A,Q)
    SHL AX, 1            ; Combined shift of A and Q

    ; Step 2: Check previous A sign
    CMP AH, 0
    JGE A_POSITIVE

A_NEGATIVE:
    ADD AH, BL           ; A = A + M
    JMP CHECK_SIGN

A_POSITIVE:
    SUB AH, BL           ; A = A - M

CHECK_SIGN:
    ; Step 3: Set Q0 based on new A
    CMP AH, 0
    JGE SET_ONE

    ; If A < 0 → Q0 = 0
    AND AL, 0FEH         ; Clear LSB (Q0 = 0)
    JMP CONTINUE

SET_ONE:
    OR AL, 01H           ; Set LSB (Q0 = 1)

CONTINUE:
    LOOP NEXT_STEP

    ; Final Correction Step
    CMP AH, 0
    JGE SAVE_RESULT
    ADD AH, BL           ; If A < 0 → restore A

SAVE_RESULT:
    MOV quotient, AL
    MOV remainder, AH

    ; Exit Program
    MOV AH, 4CH
    INT 21H

MAIN ENDP
CODE ENDS
END MAIN
