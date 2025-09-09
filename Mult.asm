// This file is based on part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: Mult.asm

// Multiplies R1 and R2 and stores the result in R0.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)

// Initialize result = 0
@0
M=0

// Load R2 into a counter variable
@2
D=M
@counter
M=D

// Load R1 (the value to repeatedly add)
@1
D=M
@multiplicand
M=D

// Loop: while counter > 0, result += multiplicand
(LOOP)
    @counter
    D=M
    @END
    D;JEQ     // if counter == 0, goto END

    // result += multiplicand
    @multiplicand
    D=M
    @0
    M=M+D

    // counter -= 1
    @counter
    M=M-1

    @LOOP
    0;JMP

// End of program
(END)
@END
0;JMP