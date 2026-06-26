TITLE   Dot Matrix Display E F H
#MAKE_EXE#

DSEG    SEGMENT 'DATA'

    ; Each letter = 5 bytes (one per column)
    ; Each byte = 7 bits: bit6=row1(top) ... bit0=row7(bottom)

    ; Letter E  (ports 2000h-2004h)
    E_FONT  DB  01111111b   ; col1: left stem (full)
            DB  01001001b   ; col2: top + mid + bot
            DB  01001001b   ; col3: top + mid + bot
            DB  01001001b   ; col4: top + mid + bot
            DB  01000001b   ; col5: top + bot only

    ; Letter F  (ports 2005h-2009h)
    F_FONT  DB  01111111b   ; col1: left stem (full)
            DB  00001001b   ; col2: top + mid
            DB  00001001b   ; col3: top + mid
            DB  00001001b   ; col4: top + mid
            DB  00000001b   ; col5: top only

    ; Letter H  (ports 200Ah-200Eh)
    H_FONT  DB  01111111b   ; col1: left stem (full)
            DB  00001000b   ; col2: mid only
            DB  00001000b   ; col3: mid only
            DB  00001000b   ; col4: mid only
            DB  01111111b   ; col5: right stem (full)

DSEG    ENDS

SSEG    SEGMENT STACK 'STACK'
    DW  100h DUP(?)
SSEG    ENDS

CSEG    SEGMENT 'CODE'

START   PROC    FAR
    PUSH    DS
    MOV     AX, 0
    PUSH    AX
    MOV     AX, DSEG
    MOV     DS, AX
    MOV     ES, AX

    ; Write E to segment 1 (2000h-2004h)
    MOV     SI, OFFSET E_FONT
    MOV     DX, 2000h
    CALL    WRITE_LETTER

    ; Write F to segment 2 (2005h-2009h)
    MOV     SI, OFFSET F_FONT
    MOV     DX, 2005h
    CALL    WRITE_LETTER

    ; Write H to segment 3 (200Ah-200Eh)
    MOV     SI, OFFSET H_FONT
    MOV     DX, 200Ah
    CALL    WRITE_LETTER

    RET
START   ENDP

;--------------------------------------------------
; WRITE_LETTER
;   SI = pointer to 5-byte font data
;   DX = base port of target segment
;--------------------------------------------------
WRITE_LETTER PROC
    PUSH    AX
    PUSH    CX
    PUSH    DX
    PUSH    SI

    MOV     CX, 5           ; 5 columns per letter

WRITE_COL:
    LODSB                   ; AL = column byte
    OUT     DX, AL          ; send to current port
    INC     DX              ; advance to next column port
    LOOP    WRITE_COL

    POP     SI
    POP     DX
    POP     CX
    POP     AX
    RET
WRITE_LETTER ENDP

CSEG    ENDS
END     START