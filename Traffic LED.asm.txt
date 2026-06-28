TITLE   Traffic Light Control System - 8086
; Note: Set the emulator delay to 100 ms in Emu8086 
;       and 10 ms in the I/O Emulation Kit to match the timing.
#MAKE_EXE#

DSEG    SEGMENT 'DATA'
DSEG    ENDS

SSEG    SEGMENT STACK   'STACK'
        DW      100h    DUP(?)
SSEG    ENDS

CSEG    SEGMENT 'CODE'

START   PROC    FAR
    ; Store return address to OS:
    PUSH    DS
    MOV     AX, 0
    PUSH    AX

    ; Set segment registers:
    MOV     AX, DSEG
    MOV     DS, AX
    MOV     ES, AX

    ; Initialize Port Address
    MOV     DX, 2070h

MAIN_LOOP:

    ; --- 1. RED LIGHT ON (10 Seconds) ---
    MOV     AL, 01h         ; Bit 0 = Red LED ON
    OUT     DX, AL          ; Output to hardware port
    MOV     CX, 100         ; 100 iterations * 100ms delay = 10 seconds
RED_DELAY:
    NOP                     ; Do nothing, wait for emulator clock tick
    LOOP    RED_DELAY

    ; --- 2. YELLOW LIGHT ON (5 Seconds) ---
    MOV     AL, 02h         ; Bit 1 = Yellow LED ON
    OUT     DX, AL
    MOV     CX, 50          ; 50 iterations * 100ms delay = 5 seconds
YELLOW_DELAY1:
    NOP
    LOOP    YELLOW_DELAY1

    ; --- 3. GREEN LIGHT ON (15 Seconds) ---
    MOV     AL, 04h         ; Bit 2 = Green LED ON
    OUT     DX, AL
    MOV     CX, 150         ; 150 iterations * 100ms delay = 15 seconds
GREEN_DELAY:
    NOP
    LOOP    GREEN_DELAY

    ; --- 4. YELLOW LIGHT ON (5 Seconds) ---
    MOV     AL, 02h         ; Bit 1 = Yellow LED ON
    OUT     DX, AL
    MOV     CX, 50          ; 50 iterations * 100ms delay = 5 seconds
YELLOW_DELAY2:
    NOP
    LOOP    YELLOW_DELAY2

    ; Repeat the pattern continuously
    JMP     MAIN_LOOP

    RET
START   ENDP

CSEG    ENDS 
        END    START
