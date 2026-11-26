
// Box.asm for K = 77
// Draws a 32x20 pixel black box starting at Row 77
// Starting Screen Address = SCREEN (16384) + 32 * 77 = 18848

(LOOP)
    // Read keyboard status
    @KBD
    D=M
    @SET_BLACK
    D;JNE

    @color
    M=0
    @DRAW_INIT
    0;JMP

(SET_BLACK)
    @color
    M=-1

(DRAW_INIT)
    @18848
    D=A
    @addr
    M=D

    @20
    D=A
    @rows
    M=D

(ROW_LOOP)
    @rows
    D=M
    @LOOP
    D;JEQ

    // Draw Word 0
    @color
    D=M
    @addr
    A=M
    M=D

    // Draw Word 1
    @color
    D=M
    @addr
    A=M+1
    M=D

    // Move to next row
    @32
    D=A
    @addr
    M=D+M

    // Decrement row counter
    @rows
    M=M-1

    @ROW_LOOP
    0;JMP
